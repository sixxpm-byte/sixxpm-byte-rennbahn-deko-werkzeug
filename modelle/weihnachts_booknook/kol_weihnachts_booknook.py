import subprocess,sys,itertools,re,numpy as np,trimesh,manifold3d as m3,concurrent.futures as cf,os
mst=sys.argv[1]; extra=sys.argv[2:]; os.makedirs("k",exist_ok=True)
log=subprocess.run(["openscad","-D",f"massstab={mst}","-D",'teil="none"']+sum([["-D",x] for x in extra],[])+["-o","/tmp/y.csg",os.path.join(os.path.dirname(os.path.abspath(__file__)),"weihnachts_booknook.scad")],capture_output=True,text=True).stderr
print("\n".join(l for l in log.splitlines() if "WARN" in l or "INFO" in l))
ids=[]
if "DRUCK|" not in log: sys.exit("ABBRUCH "+log[:300])
for l in re.findall(r'DRUCK\|([^"]+)',log):
    n,c=l.split("|")[0],int(l.split("|")[1])
    for i in ([n] if n!="girlande" else [f"girlande{k}" for k in range(1,c+1)]):
        if i not in ids: ids.append(i)
def ex(i):
    f=f"k/{i}.stl"; 
    if os.path.exists(f): os.remove(f)
    subprocess.run(["openscad","-D",f"massstab={mst}","-D",f'nur_teil="{i}"']+sum([["-D",x] for x in extra],[])+["-o",f,os.path.join(os.path.dirname(os.path.abspath(__file__)),"weihnachts_booknook.scad")],capture_output=True)
    m=trimesh.load(f); return i,m3.Manifold(m3.Mesh(np.asarray(m.vertices,np.float32),np.asarray(m.faces,np.uint32)))
with cf.ThreadPoolExecutor(2) as p: M=dict(p.map(ex,ids))
bad=0
for i,m in M.items():
    if m.is_empty(): print("LEER",i); bad+=1
for a,b in itertools.combinations(M,2):
    x=M[a]^M[b]
    if x.volume()>0.02: print(f"{a} x {b}: {x.volume():.2f} mm³ bei",np.round(x.bounding_box(),1).tolist()); bad+=1
print("Teile",len(M),"Schnitte:",bad)
