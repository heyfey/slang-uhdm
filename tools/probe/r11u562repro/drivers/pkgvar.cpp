// pkgvar <db>: every package variable's typespec: identity, parent, instance (all/top packages, and module vars)
#include <uhdm/uhdm.h>
#include <uhdm/vpi_uhdm.h>
#include <filesystem>
#include <iostream>
#include <map>
using namespace UHDM;
static std::map<const void*,int> ids;
static int id(const void*p){ if(!p) return 0; auto it=ids.find(p); if(it!=ids.end()) return it->second; int n=ids.size()+1; ids[p]=n; return n;}
static std::string d(const BaseClass*o){ if(!o) return "null"; return std::string(UhdmName(o->UhdmType()))+"#"+std::to_string(id(o))+"("+std::string(o->VpiName())+")"; }
static void vars(const char*tag,const BaseClass*owner,const VectorOfvariables*vs){ if(!vs) return; for(auto*v:*vs){ const typespec*t=nullptr; if(auto*rt=v->Typespec()) t=rt->Actual_typespec(); std::cout<<tag<<" "<<d(owner)<<" var "<<d(v)<<" fn="<<v->VpiFullName()<<" rt="<<d(v->Typespec())<<" ts="<<d(t); if(t) std::cout<<" tsParent="<<d(t->VpiParent())<<" tsInst="<<d(t->Instance()); std::cout<<"\n";}}
int main(int argc,char**argv){ Serializer s; auto h=s.Restore(std::filesystem::path(argv[1])); auto*des=(design*)((uhdm_handle*)h[0])->object;
 if(des->AllPackages()) for(auto*p:*des->AllPackages()) vars("allPkg",p,p->Variables());
 if(des->TopPackages()) for(auto*p:*des->TopPackages()) vars("topPkg",p,p->Variables());
 if(des->AllModules()) for(auto*m:*des->AllModules()) vars("allMod",m,m->Variables());
 if(des->TopModules()) for(auto*m:*des->TopModules()) vars("topMod",m,m->Variables());
 if(des->AllClasses()) for(auto*c:*des->AllClasses()) vars("allCls",c,c->Variables());
}
