import os, sys, json
out = sys.argv[1]
HDRALL = """interface I #(parameter W = 1);
  logic a;
  modport mp(input a);
endinterface
package pk;
  typedef logic [3:0] t;
  class C #(int P = 1);
    typedef int t;
  endclass
endpackage
typedef int ut;
typedef int ua_t[2];
typedef virtual I vif_t;
class K; endclass
class Kp #(int P = 1); endclass
logic [3:0] gx;
`define RTM logic [7:0]
`define VIRT virtual
"""
IF="interface I #(parameter W = 1);\n  logic a;\n  modport mp(input a);\nendinterface\n"
PK="package pk;\n  typedef logic [3:0] t;\n  class C #(int P = 1);\n    typedef int t;\n  endclass\nendpackage\n"
# name, written RT text (what stands between `function ` and the name), dpi-ok, pkg-ok
TYPES = [
 ("int","int",1,1),("lv8","logic [7:0]",1,1),("lsg","logic signed",1,1),("ut","ut",0,0),
 ("pkt","pk::t",0,1),("cls","K",0,0),("clsp","Kp #(8)",0,0),("pkct","pk::C #(8)::t",0,1),
 ("enum","enum {EA, EB}",0,1),("struct","struct packed {logic a;}",0,1),("str","string",1,1),
 ("chd","chandle",1,1),("evt","event",0,1),("typeof","type(gx)",0,0),("vi","virtual I",0,0),
 ("vii","virtual interface I",0,0),("vip","virtual I #(8)",0,0),("vimp","virtual I.mp",0,0),
 ("vift","vif_t",0,0),("uat","ua_t",0,0),("impl","[3:0]",0,1),("sgn","signed",0,1),
 ("none","",1,1),("void","void",1,1),
 ("bcmt","logic [7:0] /*c*/",0,1),("lcmt","logic [7:0] // c\n",0,1),("mac","`RTM",0,0),
 ("macv","`VIRT I",0,0),("vicmt","virtual I /*c*/",0,0),("bit2","bit [1:0][3:0]",1,1),
]
WR = {
 "w1cls":  "class c1;\n  function {RT} f1();\n  endfunction\nendclass\n",
 "w2mod":  "module m2;\n  function {RT} f2();\n  endfunction\nendmodule\n",
 "w3pkg":  "package p3;\n  function {RT} f3();\n  endfunction\nendpackage\n",
 "w4ext":  "class c4;\n  extern function {RT} f4();\nendclass\nfunction {RT} c4::f4();\nendfunction\n",
 "w5pure": "virtual class c5;\n  pure virtual function {RT} f5();\nendclass\n",
 "w6ifc":  "interface class c6;\n  pure virtual function {RT} f6();\nendclass\n",
 "w7stub": "class c7;\n  extern function {RT} f7();\nendclass\n",
 "w8dpi":  "module m8;\n  import \"DPI-C\" function {RT} f8();\nendmodule\n",
}
n=0
for tn, rt, dpi, pk in TYPES:
  for wn, w in WR.items():
    if wn=="w8dpi" and not dpi: continue
    if wn=="w3pkg" and not pk: continue
    if wn in ("w4ext","w7stub") and tn=="none": pass
    d = os.path.join(out, f"{tn}_{wn}")
    os.makedirs(d, exist_ok=True)
    body = w.replace("{RT}", rt).replace("function  ", "function ")
    if rt == "": body = body.replace("function  ", "function ")
    need = {"ut":"typedef int ut;\n","pkt":PK,"pkct":PK,"cls":"class K; endclass\n","clsp":"class Kp #(int P = 1); endclass\n",
            "typeof":"logic [3:0] gx;\n","vift":IF+"typedef virtual I vif_t;\n","uat":"typedef int ua_t[2];\n",
            "mac":"`define RTM logic [7:0]\n","macv":IF+"`define VIRT virtual\n"}
    hdr = need.get(tn, IF if tn.startswith("vi") else "")
    open(os.path.join(d,"dut.sv"),"w").write("// verifier 874: return type `%s` in writer %s\n" % (rt.strip().replace("\n"," "), wn) + hdr + body)
    n+=1
print(n)
