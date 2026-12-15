#include <unistd.h>
//------------------------------------------------------------------------------
//! @file TaskFuncEmit.cpp
//! @brief User tasks and functions (module Task_funcs) and their io_decls
//
// SPDX-License-Identifier: MIT
//------------------------------------------------------------------------------
#include "UhdmExporter.h"

#include "EmitHelpers.h"

#include "slang/ast/EvalContext.h"
#include "slang/ast/statements/ConditionalStatements.h"
#include "slang/ast/statements/LoopStatements.h"
#include "slang/ast/symbols/SubroutineSymbols.h"

#include <algorithm>
#include <vector>
#include <uhdm/UhdmListener.h>
#include <uhdm/ElaboratorListener.h>
#include <uhdm/clone_tree.h>
#include "law/LawSwitch.h"
#include "law/LawState.h"

namespace slang_uhdm {
// § multiDimTdRetTwin733 — the listing shape of unitAssocTdMultiDim406
// (TypeEmit.cpp).
extern bool g406MultiDim;
// § pureProtoFormalTdCopy749 -- the copy's own range (TypeEmit.cpp,
// § lawSCopyOwnsRange739).
UHDM::VectorOfrange* lawSOwnRangeVec739(UHDM::Serializer& s, UHDM::VectorOfrange* rs,
                                        UHDM::BaseClass* owner);
bool multiDimTdShape406(const slang::ast::TypeAliasType& ta);
// § unpTdCloneShape733v (ParamEmit.cpp) — the verifier's shape bounds.
bool unpTdCloneShape733v(const slang::ast::TypeAliasType& ta);
// § importedPkgTwinKeepsBinding672v — true when an import item names the
// package `pkg` (`import pkg::*;`, `import pkg::<any member>;`) inside a
// module or an interface, or at compilation-unit scope; an import inside a
// package or a program does not count (golden pairs in
// tools/probe/v11u672repro/cases/F: v25 module / v27 program, v24 the
// compilation unit, v22 an interface, v26 an explicit import of another
// member).
static bool pkgImportedByInstance672v(const slang::ast::Compilation& comp,
                                      std::string_view pkg) {
    using namespace slang::syntax;
    std::function<bool(const SyntaxNode&)> walk = [&](const SyntaxNode& n) -> bool {
        if (n.kind == SyntaxKind::PackageImportItem &&
            n.as<PackageImportItemSyntax>().package.valueText() == pkg) {
            for (const SyntaxNode* up = n.parent; up; up = up->parent) {
                switch (up->kind) {
                case SyntaxKind::ModuleDeclaration:
                case SyntaxKind::InterfaceDeclaration:
                    return true;
                case SyntaxKind::PackageDeclaration:
                case SyntaxKind::ProgramDeclaration:
                    return false;
                default:
                    break;
                }
            }
            return true;  // compilation-unit scope
        }
        for (size_t i = 0, c = n.getChildCount(); i < c; i++)
            if (auto* ch = n.childNode(i); ch && walk(*ch))
                return true;
        return false;
    };
    for (auto& tree : comp.getSyntaxTrees())
        if (tree && walk(tree->root()))
            return true;
    return false;
}

// § varImplicitTypeLocal666 (StmtEmit.cpp)
bool varImplicitTs666(const slang::ast::ValueSymbol& v, slang::SourceRange& span, bool& sgn);

// § ifaceScopedTdResolves595 (r11u595, R11U595_IFACESCOPEDTD_OFF; cases
// tests/probe/r11u595repro/cases/S) — Surelog v1.94 registers a package's or
// module's interface class as a class of that scope (CompilePackage.cpp /
// CompileModule.cpp collect paInterface_class_declaration), so a name
// `ic::T` written there resolves to the class's typedef object (golden
// s02_pkg / s03_mod int_typespec (T) 3:11-3:14); a $unit interface class is
// still not found (s01_unit: unsupported_typespec `ic::`), the cell
// § ifaceClsScopedArgUnsup414 keeps.  True when 414 stands down: a PACKAGE
// home only — a module home abstains (tools/probe/r11u595repro/cases/S
// s03_mod, s06_mod_noimpl: the typedef's object of a module class is not
// in typedefTs when the subroutine is emitted, so 414's bytes stay).
// § ifaceScopedTdModHome749 -- the interface class `ic` is declared in a
// MODULE or a PROGRAM, directly or in a generate block of one (not in an
// interface, not in $unit, not in a package).
static bool ifaceTdModHome749(const slang::ast::Scope* ic) {
    auto* home = ic ? ic->asSymbol().getParentScope() : nullptr;
    while (home && (home->asSymbol().kind == slang::ast::SymbolKind::GenerateBlock ||
                    home->asSymbol().kind == slang::ast::SymbolKind::GenerateBlockArray))
        home = home->asSymbol().getParentScope();
    if (!home || home->asSymbol().kind != slang::ast::SymbolKind::InstanceBody)
        return false;
    auto dk = home->asSymbol().as<slang::ast::InstanceBodySymbol>().getDefinition().definitionKind;
    return (dk == slang::ast::DefinitionKind::Module ||
            dk == slang::ast::DefinitionKind::Program) &&
           lawOn(749, "R11U749_IFACETDMOD_OFF");
}
// § ifaceTdReaderFirst749v (v11u749, R11V749_MODHOME_OFF; grid
// tools/probe/v11u749repro, CLAUSES) -- in a module or program home golden
// binds the typedef's object only for a reader whose class is listed BEFORE
// the interface class (by name, as ours: the typedef's object does not exist
// yet when the reader is emitted, the deferred binding).  A reader listed
// after it gets an unnamed use-site copy of the target spanned at the
// written `ic::T` (pair VO/o01_ic_Zc against VO/o02_ic_jc), which the law
// does not write: 414's unsupported_typespec stays.  It stays too for a
// qualifier that is not the typedef's own class (`i2::T` of a typedef
// inherited from `i1`: golden 414's object, VM/n19 against VO/o15), and at
// the design's end for a class whose name another class of the design
// carries (golden binds by name to the other scope's typedef: VM/n03,
// VO/o14, VO/o19).  414's object is written first and the deferred
// reference is rebound only at the end, so a typedef that is never listed
// (string, real) keeps the base's bytes (VM/t_string, VM/t_real).
static bool ifaceTdModFix749v(const slang::ast::Scope* ic) {
    return ifaceTdModHome749(ic) && fixOn(749, "R11V749_MODHOME_OFF");
}
// The written qualifier of `q::T` names the typedef's own class.
static bool ifaceTdOwnQual749v(const slang::syntax::NameSyntax* left,
                               const slang::ast::Scope* ic) {
    return left && ic && left->kind == slang::syntax::SyntaxKind::IdentifierName &&
           left->as<slang::syntax::IdentifierNameSyntax>().identifier.valueText() ==
               ic->asSymbol().name;
}
static bool ifaceTdResolves595(const slang::ast::Scope* ic, const slang::ast::Type* td) {
    if (!ic || !lawOn(595, "R11U595_IFACESCOPEDTD_OFF"))
        return false;
    auto* home = ic->asSymbol().getParentScope();
    // § ifaceScopedTdModHome749 (r11u749, R11U749_IFACETDMOD_OFF; grid
    // tools/probe/r11u749repro, CLAUSES) -- a MODULE or PROGRAM home, also
    // through generate blocks, resolves `ic::T` as a package home does
    // (golden v1.96 S/s03_mod, S/s06_mod_noimpl, M/m10, M/m11, M/m16 and
    // sv-tests 8.26.3--type_access_implements: the formal and the return
    // bind the interface class's typedef object, int_typespec (T) at the
    // typedef), where pass 595 abstained; a $unit home (S/s01_unit) and an
    // INTERFACE home, generate block or not (h07_interface_home, M/m15:
    // Surelog lists the interface's classes at the design) keep 414's
    // unsupported_typespec.
    // The class of a module is listed after the classes whose names sort
    // before it, so the typedef's object may not exist yet when the reader
    // is emitted: the reference is then bound at the design's end
    // (ifaceTdDefer749, UhdmExporter.cpp final287).
    if (!home || (home->asSymbol().kind != slang::ast::SymbolKind::Package &&
                  !ifaceTdModHome749(ic)))
        return false;
    // § ifaceScopedTdTarget595v (v11u595, R11V595_TDTARGET_OFF; cases
    // tests/probe/v11u595repro/cases/S) — the package home resolves only a
    // typedef whose target is written as a type of its own (a keyword
    // type, a vector, a struct): golden v1.94 keeps the unsupported_typespec
    // `ic::T` when the class's `typedef base_t T` names another typedef
    // (pair S/k01_int, S/k02_tdtd: the base_t's package typedef, the class's
    // own and a logic vector alike), the bytes 414 writes.  An enum target
    // (golden binds the enum typedef, ours has no class enum typedef object)
    // and a `type(...)` target (golden binds a copy named `sp::T`) abstain
    // to the same bytes (residues tools/probe/v11u595repro/cases/S).
    if (td && td->kind == slang::ast::SymbolKind::TypeAlias &&
        fixOn(595, "R11V595_TDTARGET_OFF"))
        if (auto* ts = td->as<slang::ast::TypeAliasType>().targetType.getTypeSyntax();
            ts && (ts->kind == slang::syntax::SyntaxKind::NamedType ||
                   ts->kind == slang::syntax::SyntaxKind::TypeReference ||
                   ts->kind == slang::syntax::SyntaxKind::EnumType)) {
            lawTrace(595, "§ ifaceScopedTdTarget595v", std::string(td->name));
            return false;
        }
    return true;
}

// r11u412: a return type naming a TYPEDEF (a typedef declaration), never a
// type parameter (slang models `type T` as a TypeAliasType of the class too;
// probe r10uvm52repro/a1 c3_typeparam, the UVM generic classes).
// § typedFormalKeepsDefault614, verifier abstention (v11u614,
// R11V614_PKGPARAMDV_OFF) — a default that names a parameter of the package
// holding the subroutine by its simple name: golden writes a ref_obj to it
// (bound to the parameter's value in a package function, bare in a class of
// the package), and our default path folds it to a constant
// (§ formalDefaultBindsLikeBody13 residue R3, which the direction-keyword
// twin keeps).  The law does not add that constant: the default stays
// dropped there (golden v11u614 cases/VD: d14 vd01 vd02 vd15 vd25 kept as a
// ref_obj in golden; the same parameter written `p::P` folds in golden and in
// ours, vd22; another package's parameter, scoped vd21 or imported vd23,
// folds in golden too).
static bool dvOwnPkgParam614(const slang::ast::Expression& dv,
                             const slang::ast::Scope* subScope) {
    using namespace slang::ast;
    bool hit = false;
    dv.visit(makeVisitor([&](auto& v, const NamedValueExpression& nv) {
        auto& sym = nv.symbol;
        if (sym.kind == SymbolKind::Parameter && nv.syntax &&
            nv.syntax->kind == syntax::SyntaxKind::IdentifierName) {
            auto* ps = sym.getParentScope();
            if (ps && ps->asSymbol().kind == SymbolKind::Package)
                for (auto* sc = subScope; sc;
                     sc = sc->asSymbol().getParentScope())
                    if (sc == ps) {
                        hit = true;
                        break;
                    }
        }
        v.visitDefault(nv);
    }));
    return hit;
}
// § typedFormalKeepsDefault614, verifier fix round 2
// (R11V614_OWNDEFAULT_OFF): true when the formal's own ANSI port syntax is
// written without a default value (`= expr`), whatever default slang hands
// the symbol (an out-of-block definition's formal inherits its prototype's).
static bool ownSyntaxNoDefault614(const slang::ast::Symbol& arg) {
    for (auto q = arg.getSyntax(); q; q = q->parent)
        if (q->kind == syntax::SyntaxKind::FunctionPort)
            return q->as<syntax::FunctionPortSyntax>().declarator->initializer ==
                   nullptr;
    return false;
}
// § clsTdRefFormalRetNoStamp751 — a formal or the return of a subroutine
// typed by a class-scope typedef whose object is a class_typespec (the
// SharedTd9::ClassKeyTs cell: the class_defn's own listing object) never
// stamps that object with the subroutine's package.  Golden's vpiInstance on
// such an object is a listing fact (§ classKeyTsScopeOwner35, the package
// anchor of § classNestedClassTdJoinsPkgGroup50): an out-of-body method's
// formal or return that names it leaves it bare.  Measured on golden pairs,
// cases/G of tests/probe/r11u751repro and tools/probe/r11u751repro: the own
// typedef of a specialization (g01 formal, g03 task formal, g05 return
// written `C::g_t`), an inherited one (g04), a second typedef of a plain
// class (g06): golden bare, ours stamped.  The law abstains when a PACKAGE-level typedef names the same
// class (the generic class of a specialization): Surelog shares the object
// with that package listing, which stamps it (g07 a specialization, g09 a
// plain class: golden stamped).  Site 4 is not this law's (g08, an
// out-of-body constructor local written `D::g_t`: golden stamped).
// The head is `uvm_reg_frontdoor::m_guard_t` on BuildUVMPkg.  Switch
// R11U751_CLSKEYREFSTAMP_OFF.
static bool clsKeyRefNoStamp751(const slang::ast::Compilation& comp,
                                const slang::ast::Symbol& declSym,
                                const std::string& what) {
    using namespace slang::ast;
    if (!slang_uhdm::lawOn(751, "R11U751_CLSKEYREFSTAMP_OFF"))
        return false;
    auto* dt = declSym.getDeclaredType();
    if (!dt)
        return false;
    const Type& can = dt->getType().getCanonicalType();
    if (can.kind != SymbolKind::ClassType)
        return false;
    auto keyOf = [](const ClassType& c) -> const void* {
        return c.genericClass ? (const void*)c.genericClass : (const void*)&c;
    };
    const void* key = keyOf(can.as<ClassType>());
    auto& memo = pkgTdNamesClass751();
    auto it = memo.find(key);
    if (it == memo.end()) {
        bool named = false;
        for (auto* pk : comp.getPackages()) {
            for (auto& m : pk->members())
                if (m.kind == SymbolKind::TypeAlias) {
                    const Type& tc = m.as<TypeAliasType>().getCanonicalType();
                    if (tc.kind == SymbolKind::ClassType &&
                        keyOf(tc.as<ClassType>()) == key) {
                        named = true;
                        break;
                    }
                }
            if (named)
                break;
        }
        it = memo.emplace(key, named).first;
    }
    if (it->second)
        return false;
    slang_uhdm::lawTrace(751, "§ clsTdRefFormalRetNoStamp751", what);
    return true;
}
static bool retIsTypedef412(const slang::ast::SubroutineSymbol& sub) {
    auto& rt = sub.getReturnType();
    if (rt.kind != slang::ast::SymbolKind::TypeAlias)
        return false;
    auto* syn = rt.getSyntax();
    return syn && syn->kind == slang::syntax::SyntaxKind::TypedefDeclaration;
}

// § unitOobFuncOnDesign402 — the $unit classes' out-of-body FUNCTION
// definitions withheld from the class listing (§ unitOobDefsNotInClass402),
// in emission order, and the one the design listing is emitting right now.
std::vector<std::pair<const slang::ast::Symbol*, const slang::ast::Symbol*>> g_unitOobFns402;
const slang::ast::Symbol* g_unitOobEmit402 = nullptr;


// The r11u191 switches (tools/probe/r11u191dec/README.md): every r11u191 law
// reads its own R11U191_<LAW>_OFF switch; R11U191_OFF drops all of them, and
// so does R11U196_OFF (the laws landed with pass r11u196).
// R11U191_TRACE=<dir> names every firing of an r11u191 law (the mover
// census): one file per process, `<dir>/<pid>.TF`, its first line the
// `-o` database path read off the command line, then one law name per firing.
void noteQualTdRt196(const UHDM::ref_typespec* rt);
static void tr191TF(const char* law) {
    static FILE* tf = lawTraceFile(191, "TF");
    if (tf) {
        fprintf(tf, "%s\n", law);
        fflush(tf);
    }
}
static bool r191TF(const char* sw) {
    if (envSet("R11U191_OFF") || envSet("R11U196_OFF"))
        return false;
    return getenv(sw) == nullptr;
}
bool landingOff(int n); // § landingSwitchReach219 (UhdmExporter.cpp)
void noteTpUse180(UHDM::typespec* ts, const slang::ast::Symbol& declSymbol,
                  const slang::syntax::SyntaxNode* typeSyn); // § classTpDefaultTsAtUse180 (TypeEmit.cpp)
void noteTpGroupMember234(UHDM::typespec* ts, const slang::ast::Symbol& declSymbol,
                          const slang::syntax::SyntaxNode* typeSyn); // § tpGroupOneSpan234 (TypeEmit.cpp)

// The r11u175 switches (tools/probe/r11u175uvm/README.md): every r11u175 law
// reads its own R11U175_<LAW>_OFF switch; R11U175_OFF drops all of them.

// § classHandleRetTsNameUnlessSameHomeComponent156 — the HOME DESIGN COMPONENT
// of a scope, keyed the way Surelog's class REGISTRY keys it
// (`Design::addClassDefinition`, and the `Compile class "…"` lines of its own
// log): a PACKAGE, a MODULE or a PROGRAM is a home; an INTERFACE and $unit are
// NOT — their classes are registered with no enclosing qualifier at all
// (`work@ifCls156`, `work@unitCls156`), so arm B's three lookup forms can never
// reach them.  The walk goes THROUGH class / subroutine / block scopes, which
// is what makes an out-of-body method answer with its home package.
static const slang::ast::Symbol* homeComp156(const slang::ast::Scope* sc) {
    for (int i = 0; i < 64 && sc; ++i) {
        auto& sym = sc->asSymbol();
        if (sym.kind == SymbolKind::Package)
            return &sym;
        if (sym.kind == SymbolKind::InstanceBody) {
            auto& def = sym.as<InstanceBodySymbol>().getDefinition();
            if (def.definitionKind == slang::ast::DefinitionKind::Interface)
                return nullptr;
            return &def;
        }
        if (sym.kind == SymbolKind::CompilationUnit)
            return nullptr;
        sc = sym.getParentScope();
    }
    return nullptr;
}

// The type name AS WRITTEN at the return-type token, which is Surelog's
// `typeName` (`compileTypespec`'s `fC->SymName(type)`, and for a `paClass_scope`
// node the `"<scope>::<name>"` it concatenates at CompileType.cpp:1524-1531).
// An UNMEASURED spelling returns empty, i.e. leaves the object anonymous —
// the pristine behaviour.
static std::string writtenTypeName156(const syntax::SyntaxNode* rsyn) {
    auto ident = [](const syntax::NameSyntax* n) -> std::string {
        if (auto* id = n->as_if<syntax::IdentifierNameSyntax>())
            return std::string(id->identifier.valueText());
        if (auto* cn = n->as_if<syntax::ClassNameSyntax>())
            return std::string(cn->identifier.valueText());
        return {};
    };
    auto* nt = rsyn ? rsyn->as_if<syntax::NamedTypeSyntax>() : nullptr;
    if (!nt || !nt->name)
        return {};
    if (auto* sn = nt->name->as_if<syntax::ScopedNameSyntax>()) {
        std::string l = ident(&*sn->left), r = ident(&*sn->right);
        if (l.empty() || r.empty())
            return {};
        return l + "::" + r;
    }
    return ident(nt->name);
}

// § structElemLocalVar687 — abstention: a PACKAGE subroutine's local or
// return whose array typespec carries a bound that is not a constant
// (`s_t [N-1:0] acc` over a package parameter `N`) keeps the base's form (its
// range folded, the struct element only): golden writes the bound as an
// operation over a ref_obj bound to the parameter's value there, which
// neither form writes (tools/probe/r11u687repro/cases/pf p02 against p04 and
// the module function p06; the enum element p05 shows the same golden
// shape).
static bool pkgOpBound687(const UHDM::typespec* ts, const Scope* home) {
    if (!ts || ts->UhdmType() != UHDM::uhdmpacked_array_typespec)
        return false;
    for (; home; home = home->asSymbol().getParentScope()) {
        auto k = home->asSymbol().kind;
        if (k == SymbolKind::Package)
            break;
        if (k == SymbolKind::InstanceBody || k == SymbolKind::CompilationUnit ||
            k == SymbolKind::ClassType)
            return false;
    }
    if (!home)
        return false;
    if (auto* rs = ((const UHDM::packed_array_typespec*)ts)->Ranges())
        for (auto* r : *rs)
            for (auto* b : {(const UHDM::any*)r->Left_expr(),
                            (const UHDM::any*)r->Right_expr()})
                if (b && b->UhdmType() != UHDM::uhdmconstant)
                    return true;
    return false;
}

// § dpiExportedPkgSubBareOwnTdUnsupported170 — is THIS subroutine's definition
// preceded, in its own package's item list, by an `export "DPI-C"` naming it?
//
// The test is the ITEM INDEX inside the package declaration, not a
// SourceLocation: Surelog's bail is produced by the ORDER of
// `CompilePackage::collectObjects_`'s single walk over that same list, and a
// raw `SourceLocation` compare across macro/include buffers is not a stable
// order (RESUME.md §9, "Emitter nondeterminism").  The per-package index maps
// are built once and memoised — uvm_pkg has one item list and hundreds of
// package-level subroutines.
bool UhdmExporter::dpiExportPrecedesDef170(const SubroutineSymbol& sub) {
    auto* ps = sub.getParentScope();
    if (!ps || ps->asSymbol().kind != SymbolKind::Package)
        return false;
    auto& pkgSym = ps->asSymbol();
    auto* pkgSyn = pkgSym.getSyntax();
    if (!pkgSyn || pkgSyn->kind != syntax::SyntaxKind::PackageDeclaration)
        return false;
    auto* subSyn = sub.getSyntax();
    if (!subSyn)
        return false;
    // The package ITEM that contains the definition (the definition syntax is
    // itself the member for a package-level `function`/`task`).
    const syntax::SyntaxNode* subMem = subSyn;
    for (int g = 0; g < 8 && subMem && subMem->parent != pkgSyn; ++g)
        subMem = subMem->parent;
    if (!subMem || subMem->parent != pkgSyn)
        return false;
    auto it = dpiExpOrder170.find((const void*)&pkgSym);
    if (it == dpiExpOrder170.end()) {
        DpiExpOrder170 ord;
        size_t i = 0;
        for (auto* mem : pkgSyn->as<syntax::ModuleDeclarationSyntax>().members) {
            ord.memberIdx[(const void*)mem] = i;
            if (mem->kind == syntax::SyntaxKind::DPIExport) {
                std::string nm(
                    mem->as<syntax::DPIExportSyntax>().name.valueText());
                if (!nm.empty())
                    ord.exportIdx.emplace(nm, i);
            }
            ++i;
        }
        it = dpiExpOrder170.emplace((const void*)&pkgSym, std::move(ord)).first;
    }
    auto mi = it->second.memberIdx.find((const void*)subMem);
    if (mi == it->second.memberIdx.end())
        return false;
    auto ei = it->second.exportIdx.find(std::string(sub.name));
    return ei != it->second.exportIdx.end() && ei->second < mi->second;
}

// § dpiExportListedAtExportItem216 — the ONE declaration node that can hold an
// `export "DPI-C"` item list.  A module, an interface, a program and a package
// all parse to `ModuleDeclarationSyntax`; nothing else has a `members` list an
// export item can sit in (a class body cannot legally carry one — slang
// rejects it at Compilation.cpp:1971 with `DPIExportDifferentScope`).
static bool dpiItemListHolder216(const slang::syntax::SyntaxNode* n) {
    switch (n->kind) {
        case syntax::SyntaxKind::ModuleDeclaration:
        case syntax::SyntaxKind::InterfaceDeclaration:
        case syntax::SyntaxKind::ProgramDeclaration:
        case syntax::SyntaxKind::PackageDeclaration:
            return true;
        default:
            return false;
    }
}

// § dpiExportListedAtExportItem216 — see the law on `DpiExportOrder216` in
// UhdmExporter.h.  Walks UP from `sym`'s syntax to the top-level item of the
// holder declaration that contains it, and memoises that holder's item table.
const UhdmExporter::DpiExportOrder216* UhdmExporter::dpiExportOrder216For(
    const Symbol& sym, size_t* itemIdxOut,
    const slang::syntax::SyntaxNode** itemOut) {
    const syntax::SyntaxNode* syn = sym.getSyntax();
    if (!syn)
        return nullptr;
    // The top-level ITEM is the ancestor whose parent IS the holder.  A member
    // nested in a generate region or a class body therefore maps to the index
    // of the item that CONTAINS it, which is what an item walk sees.
    const syntax::SyntaxNode* item = syn;
    const syntax::SyntaxNode* holder = nullptr;
    for (int g = 0; g < 32 && item && item->parent; ++g) {
        if (dpiItemListHolder216(item->parent)) {
            holder = item->parent;
            break;
        }
        item = item->parent;
    }
    if (!holder)
        return nullptr;
    auto it = dpiExportOrder216.find((const void*)holder);
    if (it == dpiExportOrder216.end()) {
        DpiExportOrder216 ord;
        size_t i = 0;
        for (auto* mem : holder->as<syntax::ModuleDeclarationSyntax>().members) {
            ord.itemIdx[(const void*)mem] = i;
            if (mem->kind == syntax::SyntaxKind::DPIExport) {
                std::string nm(
                    mem->as<syntax::DPIExportSyntax>().name.valueText());
                // FIRST export wins: Surelog's prototype is pushed by the
                // first `paDpi_import_export` item of that name and every
                // later one finds the object already listed.
                if (!nm.empty())
                    ord.exports.emplace(nm, std::make_pair(i, mem));
            }
            ++i;
        }
        it = dpiExportOrder216.emplace((const void*)holder, std::move(ord))
                 .first;
    }
    auto mi = it->second.itemIdx.find((const void*)item);
    if (mi == it->second.itemIdx.end())
        return nullptr;
    if (itemIdxOut)
        *itemIdxOut = mi->second;
    if (itemOut)
        *itemOut = item;
    return &it->second;
}

// § dpiExportListedAtExportItem216 — the `export "DPI-C"` item naming THIS
// subroutine in its own holder's item list.  Both fences are stated on the
// declaration in UhdmExporter.h.
const slang::syntax::SyntaxNode* UhdmExporter::dpiExportItem216(
    const SubroutineSymbol& sub) {
    // A DPI IMPORT is never also an export (slang: `DPIExportImportedFunc`).
    if ((sub.flags & MethodFlags::DPIImport) != MethodFlags::None)
        return nullptr;
    size_t idx = 0;
    const syntax::SyntaxNode* item = nullptr;
    const DpiExportOrder216* ord = dpiExportOrder216For(sub, &idx, &item);
    if (!ord || ord->exports.empty() || !item)
        return nullptr;
    // FENCE 1 — the subroutine's top-level item must be its OWN declaration.
    // Without this a class method would match an enclosing module's export of
    // the same bare name (the class declaration is the item we would find).
    if (item->kind != syntax::SyntaxKind::FunctionDeclaration &&
        item->kind != syntax::SyntaxKind::TaskDeclaration)
        return nullptr;
    auto e = ord->exports.find(std::string(sub.name));
    if (e == ord->exports.end())
        return nullptr;
    // FENCE 2 — the export's `function`/`task` keyword must match the
    // subroutine kind (slang's own check, Compilation.cpp:1959-1968).
    auto& de = e->second.second->as<syntax::DPIExportSyntax>();
    if (sub.subroutineKind == SubroutineKind::Function &&
        de.functionOrTask.kind == parsing::TokenKind::TaskKeyword)
        return nullptr;
    if (sub.subroutineKind == SubroutineKind::Task &&
        de.functionOrTask.kind == parsing::TokenKind::FunctionKeyword)
        return nullptr;
    // FENCE 3 (r10v216) — THE EXPORT ITEM MUST PRECEDE THE DEFINITION ITEM.
    // An export written BELOW its definition is a DIFFERENT Surelog shape and
    // this law does not describe it: the FUNCTION pass reaches the DEFINITION
    // first, `compileFunction`'s bare-name scan finds nothing, and it pushes an
    // UNSTAMPED entry at the definition's own slot; the later export item then
    // runs `compileFunctionPrototype` + `insertFunction`, which does NOT
    // re-scan, so golden ends up with TWO entries — the unstamped definition
    // where it stands, plus a SECOND, EMPTY `vpiAccessType=EXPORT` prototype at
    // the export's slot (measured: `v216_b1`/`b2`/`b3`/`b4`, every holder kind,
    // both views; the r10uvm216 README records the same shape as its R2 from
    // `r10v170repro/v170_p_export.sv`).  We emit ONE entry, so the best cell we
    // can hold is golden's UNSTAMPED DEFINITION at its own slot — which is
    // exactly what we already held.  Firing here instead moved that entry to
    // the export's slot AND stamped it, losing a cell we had:
    //   b1 (interface, separated)  ONLY-GOLDEN 3 -> 6, ONLY-OURS 1 -> 4
    //   b2 (module, separated)                 10 -> 12,           6 -> 8
    //   b3 (package, separated)                14 -> 18,          10 -> 14
    //   b4 (interface, ADJACENT below)          3 -> 5,            1 -> 3
    // so the below shape is FENCED OUT until R2 models the second entry.
    if (e->second.first > idx)
        return nullptr;
    return e->second.second;
}

// § dpiExportListedAtExportItem216 — move every DPI-exported entry of a
// FINISHED LISTING to the position its `export "DPI-C"` item occupies in the
// holder's item list, and leave every other entry's relative order EXACTLY as
// it was.
//
// THE LISTING, NOT THE EMISSION.  An earlier cut of this pass reordered
// `emitTaskFuncs`'s `items` walk instead, which is wrong twice over: CREATION
// ORDER IS LOAD-BEARING FOR BINDING (the package listing's own re-sort says so
// in `ParamEmit.cpp`, and the r10uvm216 measurement agrees — reordering the
// walk moved `BuildUVMPkg` x2 and `SeqDriver`/default by bytes with a
// BYTE-IDENTICAL `uhdm-dump`, i.e. it perturbed object creation order and
// nothing else), and a package with classes re-sorts its DEF listing
// afterwards anyway, undoing the walk's order. So the walk is left alone and
// only the LISTING is permuted, exactly as § pkgTfSeq9 already does.
//
// It is deliberately an INSERTION, not a sort by effective item index: this
// listing also receives entries that are not members of this holder at all (an
// interface that wildcard-imports a package carries that package's subroutines
// ahead of its own — 894 of MiniAmiq's 931), and an entry with no item index
// of its own must never migrate.  An exported entry is re-inserted before the
// FIRST remaining entry whose item index is >= the export's, so nothing else
// moves and an entry of unknown index is never a barrier.  An ADJACENT
// export/definition pair therefore returns to the slot it already held.
//
// `keys[i]` is entry i's item index (`kUnknown216` when it has none) and
// `expKey[i]` is its EXPORT item's index, or `kUnknown216` when it is not
// DPI-exported.
std::vector<size_t> UhdmExporter::dpiExportListingPerm216(
    const std::vector<size_t>& keys, const std::vector<size_t>& expKey) {
    std::vector<size_t> perm;
    if (keys.size() != expKey.size() || keys.size() < 2)
        return perm;
    std::vector<size_t> order;
    for (size_t i = 0; i < expKey.size(); ++i)
        if (expKey[i] != kUnknown216)
            order.push_back(i);
    if (order.empty())
        return perm;
    // ASCENDING export-item order — the order Surelog's FUNCTION pass pushes
    // the prototypes in.
    std::stable_sort(order.begin(), order.end(), [&](size_t a, size_t b) {
        return expKey[a] < expKey[b];
    });
    std::vector<size_t> outIdx;
    perm.reserve(keys.size());
    outIdx.reserve(keys.size());
    for (size_t i = 0; i < expKey.size(); ++i) {
        if (expKey[i] != kUnknown216)
            continue;
        perm.push_back(i);
        outIdx.push_back(keys[i]);
    }
    for (size_t i : order) {
        size_t x = expKey[i];
        size_t pos = perm.size();
        for (size_t j = 0; j < perm.size(); ++j)
            if (outIdx[j] != kUnknown216 && outIdx[j] >= x) {
                pos = j;
                break;
            }
        perm.insert(perm.begin() + (ptrdiff_t)pos, i);
        outIdx.insert(outIdx.begin() + (ptrdiff_t)pos, x);
    }
    // An IDENTITY permutation (every adjacent export/definition pair) is
    // reported as "nothing to do" so no caller ever rewrites a listing that
    // does not change.
    bool identity = true;
    for (size_t i = 0; i < perm.size(); ++i)
        if (perm[i] != i) {
            identity = false;
            break;
        }
    if (identity)
        perm.clear();
    return perm;
}

// Apply a permutation produced by `dpiExportListingPerm216` to the TAIL of a
// listing (the entries this `emitTaskFuncs` call contributed, which start at
// `base`).  `info->taskFuncs` can already hold entries from an earlier call
// against the same DefInfo, and those must not move.
void UhdmExporter::applyDpiExportPerm216(std::vector<UHDM::task_func*>& v,
                                         size_t base,
                                         const std::vector<size_t>& perm) {
    if (perm.empty() || v.size() != base + perm.size())
        return;
    std::vector<UHDM::task_func*> tail;
    tail.reserve(perm.size());
    for (size_t i : perm)
        tail.push_back(v[base + i]);
    for (size_t i = 0; i < tail.size(); ++i)
        v[base + i] = tail[i];
}

// § dpiExportedPkgSubBareOwnTdUnsupported170 — FENCE 2 (an import provides the
// name) and FENCE 3 (a forward typedef).  See the law on
// `dpiHomeStillResolves170` in UhdmExporter.h for both decodes; the arm is
// `tools/probe/r10v170repro/v170_t_fence.sv`.  Returns TRUE when golden
// RESOLVES the bare name anyway, in which case this law must keep its hands
// off the site.
bool UhdmExporter::dpiHomeStillResolves170(const Type& alias) {
    // FENCE 3 — the alias carries a FORWARD declaration.
    if (alias.kind == SymbolKind::TypeAlias &&
        alias.as<slang::ast::TypeAliasType>().getFirstForwardDecl())
        return true;
    // FENCE 2 — an import of the HOME package provides this simple name.
    if (!dpiExportPkgHome170)
        return false;
    std::string_view nm = alias.name;
    if (nm.empty())
        return false;
    auto* key = (const void*)&dpiExportPkgHome170->asSymbol();
    auto it = dpiImp170.find(key);
    if (it == dpiImp170.end()) {
        DpiImp170 imp;
        for (auto& mem : dpiExportPkgHome170->members()) {
            if (mem.kind == SymbolKind::ExplicitImport)
                imp.explicitNames.emplace(
                    mem.as<slang::ast::ExplicitImportSymbol>().importName);
            else if (mem.kind == SymbolKind::WildcardImport) {
                if (auto* dp =
                        mem.as<slang::ast::WildcardImportSymbol>().getPackage())
                    imp.wildcardPkgs.push_back(dp);
            }
        }
        it = dpiImp170.emplace(key, std::move(imp)).first;
    }
    if (it->second.explicitNames.count(std::string(nm)))
        return true;
    for (auto* dp : it->second.wildcardPkgs) {
        // `importPackage` copies the donor's data-type map, so only a TYPE of
        // that name can shadow the local one at `getDataType` time.
        if (auto* sym = dp->find(nm))
            if (sym->kind == SymbolKind::TypeAlias ||
                sym->kind == SymbolKind::ClassType ||
                sym->kind == SymbolKind::GenericClassDef ||
                sym->kind == SymbolKind::ForwardingTypedef)
                return true;
    }
    return false;
}

std::string UhdmExporter::classHandleRetTsName156(const SubroutineSymbol& sub,
                                                  const Type& rct) {
    // FENCE 1 — a CONSTRUCTOR.  Its return typespec is built at the
    // `classScope && sub.name == "new"` site above and never reaches this
    // mint; asserting the fence here keeps a future re-order from widening
    // the law onto a population golden answers by a different rule.
    if (sub.name == "new" ||
        (sub.flags & MethodFlags::Constructor) != MethodFlags::None)
        return {};
    // FENCE 2 — a class Surelog registers under its BARE name, i.e. a
    // builtin.sv class.  `Builtin::addBuiltinClasses`
    // (`~/git-repos/Surelog/src/DesignCompile/Builtin.cpp:385-392`) builds the
    // ClassDefinition as `work@process` but calls
    // `design->addClassDefinition(name, def)` with the SHORT name, so arm B's
    // FIRST form — `design->getClassDefinition(typeName)` — HITS for
    // `mailbox` / `process` / `semaphore` from anywhere at all.  Golden
    // therefore leaves builtin.sv's own `static function process self();`
    // ANONYMOUS even though its home differs from nothing: 9 corpus cells
    // (one per UVM row-mode) depend on this carve-out, and it was found by
    // scoring the predicate against golden, not reasoned.
    // Both faces are tested: slang's compiler-synthesized `std` package
    // (§ builtinClassTsLinksBuiltinFileDefn7's gate) and the injected
    // builtin.sv text the class_defns actually come from.
    if (isBuiltinStdClass(rct) ||
        (builtins && fullFilePath(rct.location) == builtinFilePath))
        return {};
    // FENCE 3 — a return written through a TYPEDEF is Surelog's arm A: a
    // different object with a context-dependent spelling, and one that does
    // not reach this mint (the typedef arms above claim it).  Recorded so the
    // boundary is explicit.
    if (sub.getReturnType().kind == SymbolKind::TypeAlias)
        return {};
    // ARM B — the three-form `design->getClassDefinition` lookup hits exactly
    // when the returned class shares its HOME DESIGN COMPONENT with the
    // declaring scope, and then the object is minted fresh and ANONYMOUS.
    const Scope* clsScope = rct.getParentScope();
    if (!clsScope)
        if (auto* gc = rct.as<ClassType>().genericClass)
            clsScope = gc->getParentScope();
    const Symbol* clsHome = homeComp156(clsScope);
    const Symbol* subHome = homeComp156(sub.getParentScope());
    if (clsHome && clsHome == subHome)
        return {};
    return writtenTypeName156(returnTypeSyntax(sub));
}

// § elabInvoked — every subroutine CALLED from a continuous / elaboration
// expression in the design.  The scan is a symbol+EXPRESSION walk of the root
// with STATEMENTS switched off, which is exactly the distinction Surelog
// draws (purpose-built golden, five call sites over one source):
//
//   assign a = fa(1'b1);        -> fa's io_decl gets a typespec
//   wire   f = fd(1'b1);        -> fd    "
//   parameter P2 = fc(1'b1);    -> fc    "
//   sub #(.M(w_1(X))) m1();     -> w_1   "   (ImplicitFuncArgAndReturn)
//   always @(*) r = fb(1'b1);   -> fb    NO typespec
//   function fe; fe = fa(val);  -> fe    NO typespec (a body statement)
//   initial t2(1'b0);           -> t2    NO typespec
//
// so "called somewhere" is too weak: a call reached only through a procedural
// statement leaves the formals uncompiled, exactly like never calling it.
namespace {
struct ElabCallScan
    : slang::ast::ASTVisitor<ElabCallScan, slang::ast::VisitFlags::Symbols |
                                               slang::ast::VisitFlags::Expressions> {
    std::set<const SubroutineSymbol*>& out;
    std::map<const slang::ast::ParameterSymbol*,
             const slang::ast::FormalArgumentSymbol*>& args;
    ElabCallScan(std::set<const SubroutineSymbol*>& o,
                 std::map<const slang::ast::ParameterSymbol*,
                          const slang::ast::FormalArgumentSymbol*>& a)
        : out(o), args(a) {}
    void handle(const slang::ast::CallExpression& ce) {
        if (auto* sp = std::get_if<const SubroutineSymbol*>(&ce.subroutine))
            if (*sp) {
                out.insert(*sp);
                // Record which parameter each bare-name actual binds to, so
                // the parameter's elab constant can take the formal's
                // typespec (§ elabCallFormal).
                auto fs = (*sp)->getArguments();
                auto as = ce.arguments();
                for (size_t i = 0; i < as.size() && i < fs.size(); i++) {
                    if (!as[i] || !fs[i])
                        continue;
                    const slang::ast::Expression* a0 = as[i];
                    while (a0->kind == slang::ast::ExpressionKind::Conversion)
                        a0 = &a0->as<slang::ast::ConversionExpression>()
                                  .operand();
                    if (a0->kind != slang::ast::ExpressionKind::NamedValue)
                        continue;
                    auto& sy = a0->as<slang::ast::NamedValueExpression>().symbol;
                    if (sy.kind == SymbolKind::Parameter)
                        args.emplace(&sy.as<slang::ast::ParameterSymbol>(),
                                     fs[i]);
                }
            }
        visitDefault(ce);
    }
};

// § omittedDefaultTs607 (r11u607) — the scan half: every call an
// elaboration / continuous expression makes (the ElabCallScan window above:
// symbols and expressions, no statements), and of each, the formals it leaves
// to their default.  Surelog's ExprEval::evalFunc (UHDM templates/
// ExprEval.cpp:8626-8646) appends, for a call with fewer actuals than
// formals, `reduceExpr(io->Expr())` of every trailing formal, and its "set
// args" loop (:8650-8700) gives each actual the formal's typespec in place:
// a literal default reduces to ITSELF, so the io_decl's own default constant
// is typed.  Only the TRAILING formals of a POSITIONAL call: a named call or
// an empty slot (`g(.p(i))`, `g(i, )`, `g(, i)`) gets compileTfCallArguments'
// INT:0 placeholder (Surelog CompileHelper.cpp:5045-5135) and the io_decl's
// default stays bare (grid tools/probe/r11u607repro/cases/dflt d15 d16 d20).
struct OmitDefaultScan607
    : slang::ast::ASTVisitor<OmitDefaultScan607, slang::ast::VisitFlags::Symbols |
                                                     slang::ast::VisitFlags::Expressions> {
    std::set<const void*>& out;
    // the verifier fixes' switches, read once
    const bool uninst607 = fixOn(607, "R11V607_UNINST_OFF");
    const bool varInit607 = fixOn(607, "R11V607_VARINIT_OFF");
    const bool subBody607 = fixOn(607, "R11V607_SUBBODY_OFF");
    const bool operands607 = fixOn(607, "R11V607_OPERANDS_OFF");
    explicit OmitDefaultScan607(std::set<const void*>& o) : out(o) {}
    // § omittedDefaultTs607, verifier fixes (v11u607).  Golden types the
    // default only where Surelog's evaluator reaches the call:
    // (1) not in a generate branch that is not elaborated (grid
    //     tools/probe/v11u607repro cases o06 `if (0)`, o47 a case branch:
    //     bare; o06b `if (1)`: typed).  Switch R11V607_UNINST_OFF.
    void handle(const slang::ast::GenerateBlockSymbol& gb) {
        if (gb.isUninstantiated && uninst607)
            return;
        visitDefault(gb);
    }
    // (2) not in a variable's initializer (`int v = g(1)` o16, in a
    //     generate block o16g, in a package o16p, `logic [31:0] w = g(i)`
    //     p10: bare; the net declaration assignment `wire [31:0] w = g(i)`
    //     p09 / d19: typed).  Switch R11V607_VARINIT_OFF.
    void handle(const slang::ast::VariableSymbol& vs) {
        if (vs.kind == SymbolKind::Variable && varInit607)
            return;
        visitDefault(vs);
    }
    // the VariableSymbol subclasses keep their own traversal
    void handle(const slang::ast::FormalArgumentSymbol& s) { visitDefault(s); }
    void handle(const slang::ast::ClassPropertySymbol& s) { visitDefault(s); }
    void handle(const slang::ast::FieldSymbol& s) { visitDefault(s); }
    void handle(const slang::ast::ClockVarSymbol& s) { visitDefault(s); }
    void handle(const slang::ast::LocalAssertionVarSymbol& s) { visitDefault(s); }
    void handle(const slang::ast::IteratorSymbol& s) { visitDefault(s); }
    void handle(const slang::ast::PatternVarSymbol& s) { visitDefault(s); }
    // (3) not inside a subroutine: a localparam of a function body (o18,
    //     p11) or a formal's own default (o18d) stays bare when the
    //     function is called from a continuous assignment (the localparam
    //     moved to the module, o18m: typed).  Switch R11V607_SUBBODY_OFF.
    void handle(const SubroutineSymbol& sub) {
        if (subBody607)
            return;
        visitDefault(sub);
    }
    // (4) every operation enclosing the call has only operands ExprEval's
    //     reduceExpr takes as reducible (UHDM templates/ExprEval.cpp
    //     4425-4448, the constantOperands test: a name must have a value, a
    //     part select or another kind ends it): `g(i) + i` p05, `g(1) + i`
    //     p06, `i + g()` p04, `(g(i) + 1) + i` c06, `(g(i) + i) + 1` c07,
    //     `h(g(i)) + i` c08, `g(i) + v[1:0]` c11, `i ? g(i) : 0` c12,
    //     `g(i) << i` c24, the net declaration c15: bare; `g(i) + 1` d17,
    //     `g(i) + P` c05, an enum constant c16, `v[0]` c10, `s.f` c14,
    //     `int'(i)` c20, `{i}` c22, `1 ? g(i) : 0` c13, `~g(i)` c01: typed.
    //     Switch R11V607_OPERANDS_OFF.
    bool live607 = true;
    static bool operandOk607(const slang::ast::Expression& e0) {
        using EK = slang::ast::ExpressionKind;
        const slang::ast::Expression* e = &e0;
        while (e->kind == EK::Conversion &&
               e->as<slang::ast::ConversionExpression>().isImplicit())
            e = &e->as<slang::ast::ConversionExpression>().operand();
        switch (e->kind) {
            case EK::NamedValue: {
                auto k = e->as<slang::ast::NamedValueExpression>().symbol.kind;
                return k == SymbolKind::Parameter || k == SymbolKind::EnumValue;
            }
            case EK::IntegerLiteral:
            case EK::RealLiteral:
            case EK::TimeLiteral:
            case EK::UnbasedUnsizedIntegerLiteral:
            case EK::StringLiteral:
            case EK::UnaryOp:
            case EK::BinaryOp:
            case EK::ConditionalOp:
            case EK::Inside:
            case EK::Concatenation:
            case EK::Replication:
            case EK::Conversion:
            case EK::Call:
            case EK::ElementSelect:
            case EK::MemberAccess:
            case EK::HierarchicalValue:
            case EK::SimpleAssignmentPattern:
            case EK::StructuredAssignmentPattern:
            case EK::ReplicatedAssignmentPattern:
                return true;
            default:
                return false;
        }
    }
    template<typename T, typename F>
    void gate607(const T& e, F&& operands) {
        bool sv = live607;
        if (operands607)
            operands([&](const slang::ast::Expression& o) {
                if (!operandOk607(o))
                    live607 = false;
            });
        visitDefault(e);
        live607 = sv;
    }
    void handle(const slang::ast::BinaryExpression& e) {
        gate607(e, [&](auto&& f) {
            f(e.left());
            f(e.right());
        });
    }
    void handle(const slang::ast::UnaryExpression& e) {
        gate607(e, [&](auto&& f) { f(e.operand()); });
    }
    void handle(const slang::ast::ConditionalExpression& e) {
        gate607(e, [&](auto&& f) {
            for (auto& c : e.conditions)
                f(*c.expr);
            f(e.left());
            f(e.right());
        });
    }
    void handle(const slang::ast::InsideExpression& e) {
        gate607(e, [&](auto&& f) {
            f(e.left());
            for (auto* r : e.rangeList())
                f(*r);
        });
    }
    void handle(const slang::ast::ConcatenationExpression& e) {
        gate607(e, [&](auto&& f) {
            for (auto* o : e.operands())
                f(*o);
        });
    }
    void handle(const slang::ast::ReplicationExpression& e) {
        gate607(e, [&](auto&& f) {
            f(e.count());
            f(e.concat());
        });
    }
    void handle(const slang::ast::ConversionExpression& e) {
        if (e.isImplicit()) {
            visitDefault(e);
            return;
        }
        gate607(e, [&](auto&& f) { f(e.operand()); });
    }
    void handle(const slang::ast::CallExpression& ce) {
        if (auto* sp = std::get_if<const SubroutineSymbol*>(&ce.subroutine); sp && *sp && live607) {
            size_t given = 0;
            bool positional = true;
            if (ce.syntax && ce.syntax->kind == syntax::SyntaxKind::InvocationExpression) {
                auto& ie = ce.syntax->as<syntax::InvocationExpressionSyntax>();
                if (ie.arguments)
                    for (auto* a : ie.arguments->parameters) {
                        if (a->kind != syntax::SyntaxKind::OrderedArgument)
                            positional = false;
                        ++given;
                    }
            } else if (ce.syntax) {
                positional = false;  // a call spelled another way: abstain
            }
            auto fs = (*sp)->getArguments();
            auto as = ce.arguments();
            // evalFunc gives up on the whole call, before it reaches the
            // defaults, when a given actual is a call whose reduction still
            // names one of THAT callee's formals (ExprEval.cpp:8668-8684, the
            // selfRef return): `gd(flip(inp))` with flip's formal `inp` and
            // the module's net `inp` leaves gd's default bare (probe
            // v11u546repro b12_default_arg), `gd(flip(a))` types it
            // (cases/dflt e1).  Modelled on the nested call's own actuals:
            // a non-parameter name among them spelled like a formal of the
            // nested callee.
            for (size_t i = 0; positional && i < given && i < as.size(); i++) {
                const slang::ast::Expression* a0 = as[i];
                while (a0 && a0->kind == slang::ast::ExpressionKind::Conversion)
                    a0 = &a0->as<slang::ast::ConversionExpression>().operand();
                if (!a0 || a0->kind != slang::ast::ExpressionKind::Call)
                    continue;
                auto& nc = a0->as<slang::ast::CallExpression>();
                auto* ns = std::get_if<const SubroutineSymbol*>(&nc.subroutine);
                if (!ns || !*ns)
                    continue;
                std::set<std::string_view> fn;
                for (auto* f : (*ns)->getArguments())
                    if (f)
                        fn.insert(f->name);
                for (auto* na : nc.arguments())
                    if (na)
                        na->visit(slang::ast::makeVisitor(
                            [&](auto& v, const slang::ast::NamedValueExpression& nv) {
                                if (nv.symbol.kind != SymbolKind::Parameter &&
                                    nv.symbol.kind != SymbolKind::EnumValue &&
                                    fn.count(nv.symbol.name))
                                    positional = false;
                                v.visitDefault(nv);
                            }));
            }
            if (positional)
                for (size_t i = given; i < fs.size() && i < as.size(); i++)
                    if (fs[i] && as[i] && as[i] == fs[i]->getDefaultValue())
                        out.insert(fs[i]);
        }
        visitDefault(ce);
    }
};

// § unpackedTdElem9 — the ELEMENT type of an unpacked-array formal when that
// element is a vector TYPEDEF whose typespec we already minted, and nullptr
// otherwise.  Surelog gives such a formal a fresh per-formal element typespec
// NAMED for the typedef (with a Typedef_alias back to the shared one); the
// shared-typespec fallback would leave it anonymous, and VpiName is a compared
// field.  Every unpacked shape counts — fixed-size, dynamic, queue and
// associative alike — and the typedef may be `logic`- or `bit`-based.
const Type* unpackedTdElem9(
    const Type& formalType,
    const std::map<const slang::ast::Symbol*, UHDM::typespec*>& typedefTs) {
    const Type* e0 = &formalType.getCanonicalType();
    bool arr = false;
    for (;;) {
        const Type& c0 = e0->getCanonicalType();
        if (c0.kind == SymbolKind::FixedSizeUnpackedArrayType)
            e0 = &c0.as<slang::ast::FixedSizeUnpackedArrayType>().elementType;
        else if (c0.kind == SymbolKind::DynamicArrayType)
            e0 = &c0.as<slang::ast::DynamicArrayType>().elementType;
        else if (c0.kind == SymbolKind::QueueType)
            e0 = &c0.as<slang::ast::QueueType>().elementType;
        else if (c0.kind == SymbolKind::AssociativeArrayType)
            e0 = &c0.as<slang::ast::AssociativeArrayType>().elementType;
        else
            break;
        arr = true;
    }
    if (!arr || e0->kind != SymbolKind::TypeAlias)
        return nullptr;
    auto it = typedefTs.find(e0);
    if (it == typedefTs.end())
        return nullptr;
    return (it->second->UhdmType() == UHDM::uhdmlogic_typespec ||
            it->second->UhdmType() == UHDM::uhdmbit_typespec)
               ? e0
               : nullptr;
}
// § tfItemLocalAutomaticIsNotWrittenStatic139 — THE TF-ITEM PRODUCTION'S OWN
// LIFETIME RULE, and the WRITTEN lifetime it reads.
//
// Surelog compiles a subroutine's declaration section in ONE of two places, and
// the two stamp `vpiAutomatic` by DIFFERENT rules:
//
//   * TF-ITEM production — `CompileHelper::compileTfPortDecl`
//     (CompileStmt.cpp:1576).  Its `paBlock_item_declaration` arm opens with
//     `bool is_static = false`, sets it true at a `paLifetime_Static` node and
//     leaves it false at `paLifetime_Automatic` or at no lifetime node at all
//     (:1663-1673), and then writes, for EVERY declarator of the declaration,
//         var->VpiAutomatic(!is_static);                    // :1690
//     It never looks at an initialiser, never looks at the declared type, and
//     never looks at the SUBROUTINE's own lifetime.
//   * BLOCK-ITEM production — the statement-level
//     `CompileHelper::compileDataDeclaration` (CompileStmt.cpp:1127), whose
//     `automatic_status` starts FALSE and is set only by a written `automatic`
//     (:1196).  That is § blockDeclAutomaticIsWrittenKw80 (StmtEmit.cpp) and
//     § r10fsv3 (the `else` arm below), and this pass does not touch it.
//
// `blockItems9` is already exactly the production selector (a FUNCTION takes
// the block shape iff its header carries a port-list paren; a TASK takes it
// unless the body declares io), so the law is a two-line transcription on the
// face it already names.
//
// MEASURED, golden, both views, every declaration kind
// (`g139_b_kinds.sv` `a1..q3`, 26 tf-item cells): with NO lifetime written the
// flag is 1 on int / logic / bit / real / enum / packed-struct / typedef'd /
// string-queue / dynamic-array / fixed-array / associative / class-handle
// locals alike, WITH `static` written it is 0 on every one of them, WITH
// `automatic` written it is 1 — with or without an initialiser in each case,
// and whether the subroutine is written `function f;`, `function static f;` or
// `function automatic f;` (`g139_a_homes.sv`).
enum class WrittenLife139 { None, Automatic, Static };
static WrittenLife139 writtenLife139(const slang::ast::Symbol& mv) {
    const syntax::SyntaxNode* dsyn = mv.getSyntax();
    if (!dsyn || dsyn->kind != syntax::SyntaxKind::Declarator)
        return WrittenLife139::None;
    // The declarator's parent is the whole data_declaration and the lifetime
    // keyword is one of ITS modifiers — so a MULTI-DECLARATOR declaration
    // (`static int a, b;`) answers Static for every declarator, which is what
    // Surelog does (the keyword is read once, off the shared declaration node,
    // and `!is_static` is written on each `Variable_decl_assignment`).
    const syntax::SyntaxNode* par = dsyn->parent;
    if (!par || par->kind != syntax::SyntaxKind::DataDeclaration)
        return WrittenLife139::None;
    for (auto md : par->as<syntax::DataDeclarationSyntax>().modifiers) {
        if (md.kind == parsing::TokenKind::AutomaticKeyword)
            return WrittenLife139::Automatic;
        if (md.kind == parsing::TokenKind::StaticKeyword)
            return WrittenLife139::Static;
    }
    return WrittenLife139::None;
}
}  // namespace

bool UhdmExporter::elabInvoked(const SubroutineSymbol& sub) {
    if (!elabCalledSubs) {
        elabCalledSubs.emplace();
        ElabCallScan scan(*elabCalledSubs, elabCallArgs);
        comp.getRoot().visit(scan);
    }
    return elabCalledSubs->count(&sub) != 0;
}

// § bareFormalTsReached — which subroutines get a typespec on a BARE formal.
//
// A formal written with no data type at all (`input a;` in the body, or
// `f(input a)` / `f(a)` in the header) leaves Surelog's def compile with NO
// typespec: CompileStmt's tf_item_declaration arm only builds one from a
// `paData_type` or a `paPacked_dimension` child (CompileStmt.cpp:1607-1622),
// and both are absent.  The typespec appears LATER — when the constant
// evaluator, reducing an elaboration/continuous expression, actually EXECUTES
// the subroutine and recompiles its formals.  So the question is exactly
// "does Surelog's evaluator reach this body", and the answer is a PREFIX
// walk: evalStmt aborts the moment a value it needs is not constant, and
// everything after that point in the body is never reached.
//
// Purpose-built goldens, one shape per module (arms a3/a4/a5/a6):
//   assign z = f(w);           / wire z = f(w)  -> f REACHED   (k2, k5)
//   parameter P = f(1);        (elab expression) -> f REACHED   (k3, k6)
//   always @(*) z = f(w);      (procedural)      -> NOT reached (k1 vs q2, s5)
//   never called                                 -> NOT reached (k1, k4, k8)
//   inner called from a reached body's plain stmt-> REACHED     (s1, s2, s6)
//   ...three deep, or twice in one statement     -> REACHED     (s4, u6)
//   ...inside an `if` the evaluator cannot fold  -> NOT reached (s3, u4)
//   ...inside `if (1'b1)` / a constant for loop  -> REACHED     (u1, u3)
//   ...anywhere AFTER such an `if`               -> NOT reached (u2)
//   ...BEFORE it                                 -> REACHED     (u5)
// FuncIoTypespec is the corpus instance: `assign z = fshl_s(a,s,...)` reaches
// fshl_s (whose `sbit` HAS the typespec) and its `if (arg2[width_s-1] ==
// 1'b0)` stops the walk, so fshl_u / fshl_u_1 / fshr_u — all called from
// inside that if — keep their bare `sbit` typespec-less.
//
// A formal WITH a written type is unaffected: its typespec comes from the def
// compile and exists whether or not anything calls the subroutine.
bool UhdmExporter::bareFormalTsReached(const SubroutineSymbol& sub) {
    if (!bareFormalReachSubs) {
        bareFormalReachSubs.emplace();
        // Roots: every subroutine an elaboration/continuous expression calls.
        (void)elabInvoked(sub);
        std::vector<const SubroutineSymbol*> work(elabCalledSubs->begin(),
                                                  elabCalledSubs->end());
        for (auto* r : work)
            bareFormalReachSubs->insert(r);
        while (!work.empty()) {
            const SubroutineSymbol* s0 = work.back();
            work.pop_back();
            std::vector<const SubroutineSymbol*> callees;
            evalReachedCallees(*s0, callees);
            for (auto* c : callees)
                if (bareFormalReachSubs->insert(c).second)
                    work.push_back(c);
        }
    }
    return bareFormalReachSubs->count(&sub) != 0;
}

// § evalReachedCallees — the calls Surelog's constant evaluator really makes
// while running one subroutine body.  evalStmt walks the body in order and
// gives up the moment it needs a value it does not have, so what it reaches is
// a PREFIX: statements before the give-up point, plus the branch/loop bodies
// whose controlling expression it could fold.  Modelled by TAINT rather than by
// interpretation — a value it cannot know is a FORMAL, a signal declared
// outside the subroutine, or a body local assigned from one of those.
//
// Purpose-built goldens (arms a5/a6/a7, one shape per module, plus a8/a9 for
// the call-argument side):
//   plain statement, however deeply nested in begin blocks -> REACHED (s1,s2,s6)
//   inside `if (formal)` / `case (formal)`                 -> not reached (s3,u4)
//   ANY statement after such an if                         -> not reached (u2)
//   before it                                              -> REACHED (u5)
//   inside `if (1'b1)`                                     -> REACHED (u1)
//   inside a for/while/repeat over body-local state        -> REACHED (u3,v2,v4,v5)
//   inside a loop whose bound reads a formal               -> not reached (v1)
//   after such a loop                                      -> not reached (v3)
void UhdmExporter::evalReachedCallees(
    const SubroutineSymbol& sub, std::vector<const SubroutineSymbol*>& outCallees) {
    {
        std::function<void(const Expression&, std::vector<const SubroutineSymbol*>&)>
            calls = [&](const Expression& e,
                        std::vector<const SubroutineSymbol*>& out) {
                e.visit(makeVisitor([&](auto& v, const CallExpression& ce) {
                    if (!ce.isSystemCall())
                        if (auto* sp = std::get_if<const SubroutineSymbol*>(
                                &ce.subroutine))
                            if (*sp)
                                out.push_back(*sp);
                    v.visitDefault(ce);
                }));
            };
        // The evaluator's own abort condition, modelled by TAINT rather than
        // by interpretation: a value it cannot know is a FORMAL, anything
        // outside the subroutine that is not a constant, or a body local that
        // was assigned from such a thing.  A controlling expression that reads
        // one aborts the run; everything else it can fold.  (Arm a7 is the
        // measurement that forced this over plain constant folding: `for (k =
        // 0; k < 2; ...)` over a body-local integer DOES run — the call after
        // it is reached — while the same loop written `k < a` does not, and a
        // `while (k < 2)` / `repeat (2)` runs exactly like the for.)
        std::set<const Symbol*> tainted;
        std::function<bool(const Expression&)> unknown =
            [&](const Expression& e) -> bool {
            bool bad = false;
            e.visit(makeVisitor(
                [&](auto& v, const NamedValueExpression& nv) {
                    auto k0 = nv.symbol.kind;
                    if (k0 == SymbolKind::FormalArgument || tainted.count(&nv.symbol))
                        bad = true;
                    else if (k0 == SymbolKind::Variable || k0 == SymbolKind::Net) {
                        // A signal declared outside the subroutine has no
                        // value at elaboration time.
                        bool local = false;
                        for (auto sc = nv.symbol.getParentScope(); sc;
                             sc = sc->asSymbol().getParentScope()) {
                            auto ks = sc->asSymbol().kind;
                            if (ks == SymbolKind::Subroutine ||
                                ks == SymbolKind::StatementBlock) {
                                local = true;
                                break;
                            }
                            if (ks == SymbolKind::InstanceBody ||
                                ks == SymbolKind::Package ||
                                ks == SymbolKind::CompilationUnit)
                                break;
                        }
                        if (!local)
                            bad = true;
                    }
                    v.visitDefault(nv);
                },
                [&](auto& v, const HierarchicalValueExpression& hv) {
                    if (hv.symbol.kind != SymbolKind::Parameter)
                        bad = true;
                    v.visitDefault(hv);
                }));
            return bad;
        };
        // Returns false when the evaluator would abort here — nothing after
        // this statement in the enclosing list is reached either.
        std::function<bool(const slang::ast::Statement&,
                           std::vector<const SubroutineSymbol*>&)>
            walk = [&](const slang::ast::Statement& st,
                       std::vector<const SubroutineSymbol*>& out) -> bool {
            switch (st.kind) {
                case StatementKind::List:
                    for (auto* s0 : st.as<slang::ast::StatementList>().list)
                        if (!walk(*s0, out))
                            return false;
                    return true;
                case StatementKind::Block:
                    return walk(st.as<slang::ast::BlockStatement>().body, out);
                case StatementKind::Empty:
                    return true;
                case StatementKind::VariableDeclaration: {
                    auto& vs = st.as<slang::ast::VariableDeclStatement>().symbol;
                    if (auto* iv = vs.getInitializer()) {
                        calls(*iv, out);
                        if (unknown(*iv))
                            tainted.insert(&vs);
                    }
                    return true;
                }
                case StatementKind::ExpressionStatement: {
                    auto& e0 = st.as<slang::ast::ExpressionStatement>().expr;
                    calls(e0, out);
                    if (e0.kind == ExpressionKind::Assignment) {
                        auto& ae = e0.as<AssignmentExpression>();
                        const Expression* l0 = &stripImplicitConv(ae.left());
                        while (l0->kind == ExpressionKind::ElementSelect ||
                               l0->kind == ExpressionKind::RangeSelect ||
                               l0->kind == ExpressionKind::MemberAccess) {
                            if (l0->kind == ExpressionKind::ElementSelect)
                                l0 = &stripImplicitConv(
                                    l0->as<ElementSelectExpression>().value());
                            else if (l0->kind == ExpressionKind::RangeSelect)
                                l0 = &stripImplicitConv(
                                    l0->as<RangeSelectExpression>().value());
                            else
                                l0 = &stripImplicitConv(
                                    l0->as<MemberAccessExpression>().value());
                        }
                        if (l0->kind == ExpressionKind::NamedValue) {
                            auto& ls = l0->as<NamedValueExpression>().symbol;
                            if (unknown(ae.right()))
                                tainted.insert(&ls);
                            else
                                tainted.erase(&ls);
                        }
                    }
                    return true;
                }
                case StatementKind::Return:
                    if (auto* re = st.as<slang::ast::ReturnStatement>().expr)
                        calls(*re, out);
                    return true;
                case StatementKind::Conditional: {
                    auto& cs = st.as<slang::ast::ConditionalStatement>();
                    for (auto& c0 : cs.conditions)
                        if (c0.pattern || unknown(*c0.expr))
                            return false;
                    // The condition is foldable; take the arm it selects, and
                    // both when the fold needs state this model does not keep.
                    ASTContext actx(comp.getRoot(), LookupLocation::max);
                    EvalContext ec(actx, EvalFlags::IsScript);
                    ec.flags |= rc557(cs.conditions.empty() ? nullptr : cs.conditions[0].expr.get()); // § requireConstantEval557
                    ec.pushEmptyFrame();
                    ConstantValue cv = cs.conditions.size() == 1
                                           ? cs.conditions[0].expr->eval(ec)
                                           : ConstantValue();
                    if (cv)
                        return cv.isTrue() ? walk(cs.ifTrue, out)
                                           : (cs.ifFalse ? walk(*cs.ifFalse, out)
                                                         : true);
                    if (!walk(cs.ifTrue, out))
                        return false;
                    return cs.ifFalse ? walk(*cs.ifFalse, out) : true;
                }
                case StatementKind::Case: {
                    auto& cs = st.as<slang::ast::CaseStatement>();
                    if (unknown(cs.expr))
                        return false;
                    for (auto& ig : cs.items)
                        if (!walk(*ig.stmt, out))
                            return false;
                    if (cs.defaultCase && !walk(*cs.defaultCase, out))
                        return false;
                    return true;
                }
                case StatementKind::ForLoop: {
                    auto& fl = st.as<slang::ast::ForLoopStatement>();
                    for (auto* i0 : fl.initializers)
                        if (unknown(*i0))
                            return false;
                    if (!fl.stopExpr || unknown(*fl.stopExpr))
                        return false;
                    return walk(fl.body, out);
                }
                case StatementKind::WhileLoop: {
                    auto& wl = st.as<slang::ast::WhileLoopStatement>();
                    if (unknown(wl.cond))
                        return false;
                    return walk(wl.body, out);
                }
                case StatementKind::DoWhileLoop: {
                    auto& wl = st.as<slang::ast::DoWhileLoopStatement>();
                    if (unknown(wl.cond))
                        return false;
                    return walk(wl.body, out);
                }
                case StatementKind::RepeatLoop: {
                    auto& rl = st.as<slang::ast::RepeatLoopStatement>();
                    if (unknown(rl.count))
                        return false;
                    return walk(rl.body, out);
                }
                default:
                    // Anything else (timing controls, waits, disables, ...)
                    // stops the evaluator.
                    return false;
            }
        };
        walk(body557(sub), outCallees);
    }
}

// § subCalledAsContAssignRhs — Surelog pushes the assignment's size through a
// call ONLY from a continuous assignment whose rhs IS the call: `assign a =
// f(x);` sizes every unbased-unsized literal in f's body to its return width,
// while `assign a = f(x) ^ g(y);`, a ternary operand and a procedural `<=`
// rhs all leave them unsized (measured mutation-by-mutation from
// func_forloop_onehot; Scr1SvTests width2axsize / mem_read are the unsized
// side).
bool UhdmExporter::subCalledAsContAssignRhs(const SubroutineSymbol& sub) {
    if (auto it = subContAssignRhsCache.find(&sub);
        it != subContAssignRhsCache.end())
        return it->second;
    bool found = false;
    // Only the subroutine's OWN instance body (and its generate scopes) can
    // hold such a call — a cross-module call would be hierarchical.
    const Scope* home = nullptr;
    for (auto sc = sub.getParentScope(); sc; sc = sc->asSymbol().getParentScope())
        if (sc->asSymbol().kind == SymbolKind::InstanceBody) {
            home = sc;
            break;
        }
    if (home) {
        std::function<void(const Scope&)> scan = [&](const Scope& sc) {
            for (auto& mem : sc.members()) {
                if (found)
                    return;
                if (mem.kind == SymbolKind::ContinuousAssign) {
                    auto& asn = mem.as<ContinuousAssignSymbol>().getAssignment();
                    if (asn.kind != ExpressionKind::Assignment)
                        continue;
                    const Expression* r =
                        &stripImplicitConv(asn.as<AssignmentExpression>().right());
                    if (r->kind != ExpressionKind::Call)
                        continue;
                    if (auto* sp = std::get_if<const SubroutineSymbol*>(
                            &r->as<CallExpression>().subroutine))
                        if (*sp == &sub)
                            found = true;
                }
                else if (mem.kind == SymbolKind::GenerateBlock)
                    scan(mem.as<GenerateBlockSymbol>());
                else if (mem.kind == SymbolKind::GenerateBlockArray)
                    for (auto* ge : mem.as<GenerateBlockArraySymbol>().entries)
                        scan(*ge);
            }
        };
        scan(*home);
    }
    subContAssignRhsCache[&sub] = found;
    return found;
}

// § pkgFuncFillSizedInElab — the same size-through-the-call rule, reached from
// a PACKAGE function.  subCalledAsContAssignRhs looks in the subroutine's own
// InstanceBody, which a package function does not have, so the callers have to
// be found design-wide.  Measured (u.sv / v.sv): in the ELABORATED
// (uhdmtopPackages) copy of a package, a function CALLED as the DIRECT rhs of
// a continuous assignment has its whole-variable `'0` assignment RHS respelled
// at the variable's width, exactly like the module case; the DEF
// (uhdmallPackages) copy and a never-called function keep the raw `'0`.
// Corpus: aes_pkg::aes_transpose (`transpose = '0;` at
// logic [3:0][3:0][7:0]) reads 128 zeros / size 128 in golden's elaborated
// aes_pkg, and 13 Earlgrey AllModules def entries reach it through
// parameter::Compare's Instance() recursion.
bool UhdmExporter::pkgSubCalledAsContAssignRhs(const SubroutineSymbol& sub) {
    if (!contAssignRhsCalleesBuilt9) {
        contAssignRhsCalleesBuilt9 = true;
        std::function<void(const Scope&)> scan = [&](const Scope& sc) {
            for (auto& mem : sc.members()) {
                if (mem.kind == SymbolKind::ContinuousAssign) {
                    auto& asn = mem.as<ContinuousAssignSymbol>().getAssignment();
                    if (asn.kind != ExpressionKind::Assignment)
                        continue;
                    const Expression* r = &stripImplicitConv(
                        asn.as<AssignmentExpression>().right());
                    if (r->kind != ExpressionKind::Call)
                        continue;
                    if (auto* sp = std::get_if<const SubroutineSymbol*>(
                            &r->as<CallExpression>().subroutine))
                        contAssignRhsCallees9.insert(*sp);
                }
                else if (mem.kind == SymbolKind::Instance)
                    scan(mem.as<InstanceSymbol>().body);
                else if (mem.kind == SymbolKind::InstanceArray) {
                    for (auto* e : mem.as<InstanceArraySymbol>().elements)
                        if (e->kind == SymbolKind::Instance)
                            scan(e->as<InstanceSymbol>().body);
                }
                else if (mem.kind == SymbolKind::GenerateBlock) {
                    if (!mem.as<GenerateBlockSymbol>().isUninstantiated)
                        scan(mem.as<GenerateBlockSymbol>());
                }
                else if (mem.kind == SymbolKind::GenerateBlockArray)
                    for (auto* ge : mem.as<GenerateBlockArraySymbol>().entries)
                        scan(*ge);
            }
        };
        for (auto* ti : comp.getRoot().topInstances)
            scan(ti->body);
    }
    return contAssignRhsCallees9.count(&sub) != 0;
}

// § pkgSubEvaluatedFromParamInit9 (r10earl6) — the OTHER shape that makes
// Surelog's evaluator run a function body, found DESIGN-WIDE so a package
// function is reachable: a call inside a parameter/localparam INITIALISER.
// § subEvaluatedFromParamInit models the same thing but keys on the
// subroutine's own InstanceBody, which a package function does not have —
// EvalFunc's `localparam log2RATIO4 = prim_util_pkg::vbits(RATIO);` is exactly
// that miss, and it is the regression that widened
// § pkgBodyArgTsCalledAsCaRhs from "cont-assign rhs" to "cont-assign rhs OR
// param initialiser".
bool UhdmExporter::pkgSubEvaluatedFromParamInit(const SubroutineSymbol& sub) {
    if (!paramInitCalleesBuilt9) {
        paramInitCalleesBuilt9 = true;
        auto harvest = [&](const Expression& init) {
            init.visit(makeVisitor([&](auto& v9, const CallExpression& ce9) {
                if (!ce9.isSystemCall())
                    if (auto sp9 =
                            std::get_if<const SubroutineSymbol*>(&ce9.subroutine))
                        if (*sp9)
                            paramInitCallees9.insert(*sp9);
                v9.visitDefault(ce9);
            }));
        };
        std::function<void(const Scope&)> scan = [&](const Scope& sc) {
            for (auto& mem : sc.members()) {
                if (mem.kind == SymbolKind::Parameter) {
                    if (auto* pi = mem.as<ParameterSymbol>().getInitializer())
                        harvest(*pi);
                }
                else if (mem.kind == SymbolKind::Instance)
                    scan(mem.as<InstanceSymbol>().body);
                else if (mem.kind == SymbolKind::InstanceArray) {
                    for (auto* e : mem.as<InstanceArraySymbol>().elements)
                        if (e->kind == SymbolKind::Instance)
                            scan(e->as<InstanceSymbol>().body);
                }
                else if (mem.kind == SymbolKind::GenerateBlock) {
                    if (!mem.as<GenerateBlockSymbol>().isUninstantiated)
                        scan(mem.as<GenerateBlockSymbol>());
                }
                else if (mem.kind == SymbolKind::GenerateBlockArray)
                    for (auto* ge : mem.as<GenerateBlockArraySymbol>().entries)
                        scan(*ge);
            }
        };
        for (auto* ti : comp.getRoot().topInstances)
            scan(ti->body);
        for (auto* pk : comp.getPackages())
            scan(*pk);
    }
    return paramInitCallees9.count(&sub) != 0;
}

// § tfBodyConstArgNeedsEvaldBody60 (r10uvm60) — THE SET OF SUBROUTINE BODIES
// SURELOG'S EVALUATOR DESCENDS INTO, and it is a TRANSITIVE closure, not a
// one-hop test.
//
// The two predicates above name the two SEEDS: a subroutine called as the
// DIRECT rhs of a continuous assignment, and one called inside a parameter
// initialiser.  Surelog reduces those calls, and while reducing them it runs
// the bodies — and the bodies of everything THOSE call, to any depth.  Measured
// on tools/probe/r10uvm60repro/b6_reached.sv, whose six rows differ ONLY in how
// the body holding `g60(1)` is reached:
//
//   R1 body IS a cont-assign rhs callee        golden STAMPS (size 4)
//   R2 body reached from an always_comb        golden BARE   (size 64)
//   R3 body reached from an initial block      golden BARE   (size 64)
//   R4 body reached from a localparam init     golden STAMPS (size 4)
//   R5 body TWO LEVELS under a cont-assign     golden STAMPS (size 4)  <- the
//      transitive cell: `r5_inner` is called only by `r5_outer`, and only
//      `r5_outer` is the cont-assign rhs.  A one-hop predicate calls this cell
//      BARE and UNDER-FIRES on it.
//   R6 a CLASS METHOD as a cont-assign rhs is UNREACHABLE BY THE LANGUAGE
//      (slang -Wdynamic-non-procedural) — but the verifier proved a class
//      method DOES enter the closure through a PLAIN module function that a
//      seed reaches (v2_class.sv: cont-assign rhs `caller` calls `c62::sm`),
//      and golden is BARE inside it.  See the POISONING rule below.
//
// CORRECTED AT INTEGRATION (verifier findings F1-F3, each with its own arm,
// all corpus-price-0 by the verifier's two-corpora census):
//   SEEDS are not two but "every elaboration-time constant context".  Two more
//   are measured here and were UNDER-FIRES of the two-seed law — arms
//   v3_genif.sv / v4_dim.sv flipped from cmp-clean on PRISTINE to carrying a
//   HEAD on the patched binary, because golden STAMPS inside bodies reached
//   from (a) a GENERATE-IF/CASE CONDITION (v1_reach w1) and (b) a PACKED-
//   DIMENSION BOUND (`logic [w3(4'd1):0]`, v1_reach w3), both of which
//   Surelog's evaluator must run at elaboration time exactly like a param
//   initialiser.  slang retains the bound generate condition on
//   GenerateBlockSymbol (conditionExpression / caseItemExpressions); a packed
//   dimension bound is re-bound from the declaration's TYPE SYNTAX in the
//   declaring scope — the same ASTContext + Expression::bind idiom
//   TypeEmit.cpp already uses on dimension bounds.
//   POISONING (the verifier's mechanism correction, v5_class2.sv): golden's
//   rule is "the body was actually REDUCED", and ONE callee the evaluator
//   cannot run makes it abandon the WHOLE body — a constant actual sitting
//   BESIDE the class-method call in the seed body itself stays bare (golden
//   31:31 size 64 vs caller2's control 35:22 size 4).  Same family as the
//   precUnreduced9 / siblingCallArg9 left-to-right abort laws.  So a body
//   holding a CLASS-METHOD call (the one unreducible kind measured) is
//   neither inserted nor traversed.  Class-ness of the CALLEE'S OWNER is the
//   test — reachability alone was refuted twice (v2_class, v5_class2).
//
// The closure walks call edges only (no parameter edges: § subEvaluatedFrom-
// ParamInit already models the parameter side design-wide through the seed).
bool UhdmExporter::subBodyEvaluated60(const SubroutineSymbol& sub) {
    if (!evaldBodies60Built) {
        evaldBodies60Built = true;
        // Force both seed sets to exist.  Both predicates build their cache on
        // first call, so they are called ONCE here with the argument at hand;
        // the return values are deliberately unused.
        (void)pkgSubCalledAsContAssignRhs(sub);
        (void)pkgSubEvaluatedFromParamInit(sub);
        // Seeds (c) + (d): callees of generate-if/case conditions and of
        // packed-dimension bounds, harvested design-wide in the same walk
        // shape as the two predicates above.
        std::vector<const SubroutineSymbol*> elabSeeds60;
        auto harvest60 = [&](const Expression& e60) {
            e60.visit(makeVisitor([&](auto& v60, const CallExpression& ce60) {
                if (!ce60.isSystemCall())
                    if (auto* sp60 = std::get_if<const SubroutineSymbol*>(
                            &ce60.subroutine))
                        if (*sp60)
                            elabSeeds60.push_back(*sp60);
                v60.visitDefault(ce60);
            }));
        };
        auto harvestDims60 = [&](const Symbol& m60) {
            auto* dt60 = m60.getDeclaredType();
            if (!dt60)
                return;
            auto* tsyn60 = dt60->getTypeSyntax();
            if (!tsyn60 || tsyn60->kind == syntax::SyntaxKind::ImplicitType)
                return;
            auto* it60 = tsyn60->as_if<syntax::IntegerTypeSyntax>();
            if (!it60 || it60->dimensions.empty())
                return;
            auto* psc60 = m60.getParentScope();
            if (!psc60)
                return;
            ASTContext dctx60(*psc60, LookupLocation::max);
            for (auto* d60 : it60->dimensions) {
                if (!d60->specifier ||
                    d60->specifier->kind !=
                        syntax::SyntaxKind::RangeDimensionSpecifier)
                    continue;
                auto& sel60 = *d60->specifier
                                   ->as<syntax::RangeDimensionSpecifierSyntax>()
                                   .selector;
                std::vector<const syntax::ExpressionSyntax*> bs60;
                if (auto* b60 = sel60.as_if<syntax::BitSelectSyntax>())
                    bs60.push_back(b60->expr);
                else if (auto* r60 = sel60.as_if<syntax::RangeSelectSyntax>()) {
                    bs60.push_back(r60->left);
                    bs60.push_back(r60->right);
                }
                for (auto* b60 : bs60)
                    if (b60) {
                        auto& be60 = Expression::bind(*b60, dctx60);
                        if (!be60.bad())
                            harvest60(be60);
                    }
            }
        };
        std::function<void(const Scope&)> scan60 = [&](const Scope& sc60) {
            for (auto& mem : sc60.members()) {
                if (mem.kind == SymbolKind::Variable ||
                    mem.kind == SymbolKind::Net)
                    harvestDims60(mem);
                else if (mem.kind == SymbolKind::Instance)
                    scan60(mem.as<InstanceSymbol>().body);
                else if (mem.kind == SymbolKind::InstanceArray) {
                    for (auto* e : mem.as<InstanceArraySymbol>().elements)
                        if (e->kind == SymbolKind::Instance)
                            scan60(e->as<InstanceSymbol>().body);
                }
                else if (mem.kind == SymbolKind::GenerateBlock) {
                    auto& gb60 = mem.as<GenerateBlockSymbol>();
                    if (auto* ce60 = gb60.getConditionExpression())
                        harvest60(*ce60);
                    for (auto* ci60 : gb60.caseItemExpressions)
                        if (ci60)
                            harvest60(*ci60);
                    if (!gb60.isUninstantiated)
                        scan60(gb60);
                }
                else if (mem.kind == SymbolKind::GenerateBlockArray)
                    for (auto* ge : mem.as<GenerateBlockArraySymbol>().entries)
                        scan60(*ge);
            }
        };
        for (auto* ti : comp.getRoot().topInstances)
            scan60(ti->body);
        for (auto* pk : comp.getPackages())
            scan60(*pk);
        // The closure, with whole-body ABORT on a class-method callee.  A
        // separate seen-set (not insert().second) so a poisoned body is
        // remembered as visited without ever entering the evaluated set.
        std::set<const SubroutineSymbol*> seen60;
        std::function<void(const SubroutineSymbol&)> walk =
            [&](const SubroutineSymbol& s0) {
                if (!seen60.insert(&s0).second)
                    return;
                bool poisoned60 = false;
                body557(s0).visit(makeVisitor(
                    [&](auto& v0, const CallExpression& ce0) {
                        if (!ce0.isSystemCall())
                            if (auto* sp0 = std::get_if<const SubroutineSymbol*>(
                                    &ce0.subroutine))
                                if (*sp0) {
                                    auto* oc0 = (*sp0)->getParentScope();
                                    if (oc0 && oc0->asSymbol().kind ==
                                                   SymbolKind::ClassType)
                                        poisoned60 = true;
                                }
                        v0.visitDefault(ce0);
                    }));
                if (poisoned60)
                    return;
                evaldBodies60.insert(&s0);
                body557(s0).visit(makeVisitor(
                    [&](auto& v0, const CallExpression& ce0) {
                        if (!ce0.isSystemCall())
                            if (auto* sp0 = std::get_if<const SubroutineSymbol*>(
                                    &ce0.subroutine))
                                if (*sp0)
                                    walk(**sp0);
                        v0.visitDefault(ce0);
                    }));
            };
        for (auto* s0 : contAssignRhsCallees9)
            if (s0)
                walk(*s0);
        for (auto* s0 : paramInitCallees9)
            if (s0)
                walk(*s0);
        for (auto* s0 : elabSeeds60)
            walk(*s0);
    }
    return evaldBodies60.count(&sub) != 0;
}

// § subEvaluatedFromParamInit — the subroutines Surelog's ExprEval really
// RUNS while elaborating an instance's parameters.
//
// Reducing a parameter's Rhs executes every function it calls, and resolving a
// parameter REFERENCE inside such an Rhs demands that parameter's value, which
// executes the functions ITS Rhs calls, and so on.  Execution mutates the
// shared body: an unbased-unsized literal assigned to a whole variable is
// rewritten to that variable's width (the § subCalledAsContAssignRhs rule
// again, reached from the parameter side instead of the cont-assign side).
//
// The ENTRY points are the parameters Surelog reduces at all — a
// MULTIDIMENSIONAL one is compiled with Reduce::No, so its Rhs alone never
// runs anything.  Measured (r10fim probes t3/t5/t7), one function body holding
// `l = '0;` and only the parameter declarations varied:
//
//   localparam int             R1 = h2(N);   -> h2's `l = '0;` becomes 64 zeros
//   localparam bit [3:0][15:0] P1 = f1(N);   -> f1's `l = '0;` stays `'0`/-1
//   initial z = f9(1);                       -> f9's `l = '0;` stays `'0`/-1
//
// and the chain is transitive through the multidimensional parameters
// themselves: FuncInModule's only reduced parameter is `int NEXT_N =
// get_next_n(OFFSET_LIST)`, whose argument pulls OFFSET_LIST's value, which
// pulls SUB_N_LIST_P's, which finally runs get_sub_n_list — the function that
// owns the expanded literal.
bool UhdmExporter::subEvaluatedFromParamInit(const SubroutineSymbol& sub) {
    const Scope* home = nullptr;
    for (auto sc = sub.getParentScope(); sc; sc = sc->asSymbol().getParentScope())
        if (sc->asSymbol().kind == SymbolKind::InstanceBody) {
            home = sc;
            break;
        }
    if (!home)
        return false;
    auto it = paramEvalSubsCache.find(home);
    if (it == paramEvalSubsCache.end()) {
        std::set<const SubroutineSymbol*> reached;
        std::set<const slang::ast::ParameterSymbol*> seenParams;
        std::function<void(const Expression&)> walkExpr;
        std::function<void(const SubroutineSymbol&)> walkSub =
            [&](const SubroutineSymbol& s0) {
                if (!reached.insert(&s0).second)
                    return;
                body557(s0).visit(makeVisitor(
                    [&](auto& v, std::derived_from<Expression> auto& e) {
                        walkExpr(e);
                        v.visitDefault(e);
                    }));
            };
        std::function<void(const slang::ast::ParameterSymbol&)> walkParam =
            [&](const slang::ast::ParameterSymbol& p0) {
                if (!seenParams.insert(&p0).second)
                    return;
                if (auto* pi = p0.getInitializer())
                    pi->visit(makeVisitor(
                        [&](auto& v, std::derived_from<Expression> auto& e) {
                            walkExpr(e);
                            v.visitDefault(e);
                        }));
            };
        walkExpr = [&](const Expression& e) {
            if (e.kind == ExpressionKind::Call) {
                auto& ce = e.as<CallExpression>();
                if (!ce.isSystemCall())
                    if (auto* sp = std::get_if<const SubroutineSymbol*>(&ce.subroutine))
                        walkSub(**sp);
            }
            else if (e.kind == ExpressionKind::NamedValue) {
                auto& sy = e.as<NamedValueExpression>().symbol;
                if (sy.kind == SymbolKind::Parameter)
                    walkParam(sy.as<slang::ast::ParameterSymbol>());
            }
            else if (e.kind == ExpressionKind::HierarchicalValue) {
                auto& sy = e.as<HierarchicalValueExpression>().symbol;
                if (sy.kind == SymbolKind::Parameter)
                    walkParam(sy.as<slang::ast::ParameterSymbol>());
            }
        };
        std::function<void(const Scope&)> seed = [&](const Scope& sc) {
            for (auto& mem : sc.members()) {
                if (mem.kind == SymbolKind::Parameter) {
                    auto& p0 = mem.as<slang::ast::ParameterSymbol>();
                    // Reduce::No for a multidimensional parameter: it is not
                    // an entry point, though it can still be REACHED as a
                    // value dependency of one that is.
                    int nd = 0;
                    const Type* ct = &p0.getType().getCanonicalType();
                    while (ct->kind == SymbolKind::PackedArrayType) {
                        nd++;
                        ct = &ct->as<slang::ast::PackedArrayType>()
                                  .elementType.getCanonicalType();
                    }
                    if (nd < 2)
                        walkParam(p0);
                }
                else if (mem.kind == SymbolKind::GenerateBlock)
                    seed(mem.as<GenerateBlockSymbol>());
                else if (mem.kind == SymbolKind::GenerateBlockArray)
                    for (auto* ge : mem.as<GenerateBlockArraySymbol>().entries)
                        seed(*ge);
            }
        };
        seed(*home);
        it = paramEvalSubsCache.emplace(home, std::move(reached)).first;
    }
    return it->second.count(&sub) != 0;
}

// § memberActualLeak — Surelog's constant evaluator LEAKS a function body's
// assignment into the struct TYPESPEC.
//
// `ExprEval::setValueInInstance` (UHDM ExprEval.cpp, the two
// `tmp->Actual_value(rhsexp)` sites) resolves an assignment whose Lhs is a
// hier_path through `decodeHierPath(..., ReturnType::MEMBER)`; when that
// lands on a `typespec_member` it stores reduceExpr(rhs) on the MEMBER
// itself — a per-declaration object shared by every user of the struct.  The
// evaluator only ever runs over a function body reached from a CONTINUOUS
// assignment's rhs call (an always-block call never folds), so the leak is a
// def-compile artifact of `assign x = f(...)`, not of the function.
//
// Measured, one mutation at a time, from scr1_ipic.sv (repros
// /tmp/r10scr6_v{1..6}.sv; Scr1SvTests is the corpus instance — its
// type_scr1_search_one_2_s members carry the `|din` / `~din[0]` operations of
// scr1_search_one_2's body, and that ONE object echoed through
// typespec->Instance() recursion into 49 of the test's 106 failing Compare
// vectors):
//   assign r = f(x);      f's body assignments stamp        (v1)
//   always_comb r = f(x); nothing stamps                    (v2)
//   f called from g's body, g the cont-assign rhs: f stamps  (v4/v6)
//   the stamped value is reduceExpr(rhs): a foldable rhs lands as a
//   CONSTANT, an unfoldable one as the rhs expression object itself (v5)
//
// evalStmt() aborts the whole walk the moment `invalidValue` goes true, so
// only a PREFIX of the body is ever reached; scr1_search_one_16's own
// `result.vd = |stage3_vd` is NOT stamped in golden because the for-loop
// ahead of it invalidates first (v4 vs v6 isolate exactly that).  Modelling
// Surelog's invalidation lattice would be an interpreter; we take the
// conservative prefix that is certainly reached — the leading run of
// member-assignments, stopping at the first statement of any other shape.
// Under-stamping loses nothing that was ever emitted; over-stamping would
// invent objects golden does not have.
void UhdmExporter::buildMemberActualLeak() {
    memberLeakAsgs.emplace();
    // Seed: every subroutine called as the DIRECT rhs of a continuous
    // assignment, anywhere in the design.
    std::set<const SubroutineSymbol*> reached;
    struct CaSeedScan
        : slang::ast::ASTVisitor<CaSeedScan, slang::ast::VisitFlags::Symbols> {
        std::set<const SubroutineSymbol*>& out;
        explicit CaSeedScan(std::set<const SubroutineSymbol*>& o) : out(o) {}
        void handle(const slang::ast::ContinuousAssignSymbol& ca) {
            auto& asn = ca.getAssignment();
            if (asn.kind == ExpressionKind::Assignment) {
                const Expression* r =
                    &stripImplicitConv(asn.as<AssignmentExpression>().right());
                if (r->kind == ExpressionKind::Call)
                    if (auto* sp = std::get_if<const SubroutineSymbol*>(
                            &r->as<CallExpression>().subroutine))
                        if (*sp)
                            out.insert(*sp);
            }
            visitDefault(ca);
        }
    };
    CaSeedScan seed(reached);
    comp.getRoot().visit(seed);
    // Closure: a call anywhere in a reached body may itself be evaluated.
    struct BodyCallScan
        : slang::ast::ASTVisitor<BodyCallScan, slang::ast::VisitFlags::Statements |
                                                  slang::ast::VisitFlags::Expressions> {
        std::vector<const SubroutineSymbol*>& out;
        explicit BodyCallScan(std::vector<const SubroutineSymbol*>& o) : out(o) {}
        void handle(const slang::ast::CallExpression& ce) {
            if (auto* sp = std::get_if<const SubroutineSymbol*>(&ce.subroutine))
                if (*sp)
                    out.push_back(*sp);
            visitDefault(ce);
        }
    };
    std::vector<const SubroutineSymbol*> work(reached.begin(), reached.end());
    while (!work.empty()) {
        const SubroutineSymbol* sub = work.back();
        work.pop_back();
        std::vector<const SubroutineSymbol*> callees;
        BodyCallScan bs(callees);
        body557(*sub).visit(bs);
        for (auto* c : callees)
            if (reached.insert(c).second)
                work.push_back(c);
    }
    // Prefix run of member-assignments in each reached body.
    for (auto* sub : reached) {
        // Unwrap to the statement list Surelog's evalBlock_ walks: the
        // function's `begin ... end`, whose declarations are vpiVariables.
        const slang::ast::Statement* cur = &body557(*sub);
        std::vector<const slang::ast::Statement*> stmts;
        for (int guard = 0; guard < 8; guard++) {
            if (cur->kind == StatementKind::Block) {
                cur = &cur->as<slang::ast::BlockStatement>().body;
                continue;
            }
            stmts.clear();
            if (cur->kind == StatementKind::List) {
                for (auto* st : cur->as<slang::ast::StatementList>().list)
                    if (st->kind != StatementKind::VariableDeclaration)
                        stmts.push_back(st);
                if (stmts.size() == 1 &&
                    stmts[0]->kind == StatementKind::Block) {
                    cur = stmts[0];
                    continue;
                }
            }
            else {
                stmts.push_back(cur);
            }
            break;
        }
        for (auto* st : stmts) {
            // Declarations are the block's vpiVariables, not statements the
            // evaluator walks; they neither stamp nor stop the run.
            if (st->kind == StatementKind::VariableDeclaration)
                continue;
            if (st->kind != StatementKind::ExpressionStatement)
                break;
            auto& e = st->as<slang::ast::ExpressionStatement>().expr;
            if (e.kind != ExpressionKind::Assignment)
                break;
            auto& ae = e.as<AssignmentExpression>();
            if (ae.isCompound() || ae.isNonBlocking())
                break;
            const Expression* l = &stripImplicitConv(ae.left());
            if (l->kind != ExpressionKind::MemberAccess)
                break;
            const Expression* base =
                &stripImplicitConv(l->as<MemberAccessExpression>().value());
            if (base->kind != ExpressionKind::NamedValue)
                break;
            memberLeakAsgs->insert(&e);
        }
    }
}

bool UhdmExporter::memberActualLeak(const Expression& asnExpr) {
    if (!memberLeakAsgs)
        buildMemberActualLeak();
    return memberLeakAsgs->count(&asnExpr) != 0;
}

bool UhdmExporter::isTaskScopeParam9(const Symbol& sym) {
    if (sym.kind != SymbolKind::Parameter)
        return false;
    auto* ps = sym.getParentScope();
    if (!ps)
        return false;
    auto& owner = ps->asSymbol();
    if (owner.kind != SymbolKind::Subroutine)
        return false;
    auto& sub = owner.as<SubroutineSymbol>();
    return sub.subroutineKind == SubroutineKind::Task || ansiFnBodyParams536(sub);
}

// § ansiFnBodyParamIsStatement536 (r11u536, R11U536_FNBODYPARAM_OFF;
// tools/probe/r11u536repro/cases/FL, sv-tests generated/rggen
// rggen_bit_field_counter.sv:76-77) — a FUNCTION written with a port-list
// paren compiles its body items as statements: CompileHelper::compileFunction
// takes the `paTf_port_list` arm (third_party/Surelog/src/DesignCompile/
// CompileStmt.cpp:2594-2597) and never walks tf_item declarations, so a body
// `localparam` reaches compileStmt's paLocal_parameter_declaration case
// (:611-660): a param_assign located at the whole `NAME = expr`, its Lhs a
// parameter at the same span with vpiLocalParam and the declared typespec, no
// value, no signedness, the Rhs left unparented.  compileFunction lists that
// param_assign on the function (vpiParamAssign, :2671-2678) and parents it at
// the body `begin` built for two or more items (:2655-2702, the begin located
// at the SECOND item), never in the begin's statements; no vpiParameter
// listing exists.  The name is not in the body's scope: a read of it binds the
// implicit module wire, as a task-scope parameter's does.  The paren-less
// (tf-item) function keeps the function-level model (:2598-2640, golden FL
// f03).  Measured on module and package functions; a class method abstains
// (unmeasured: compileClassFunction).
bool UhdmExporter::ansiFnBodyParams536(const SubroutineSymbol& sub) {
    if (sub.subroutineKind != SubroutineKind::Function)
        return false;
    if (auto* ps536 = sub.getParentScope();
        !ps536 || ps536->asSymbol().kind == SymbolKind::ClassType)
        return false;
    auto fsyn = sub.getSyntax();
    if (!fsyn)
        return false;
    auto* fd = fsyn->as_if<syntax::FunctionDeclarationSyntax>();
    if (!fd || !fd->prototype || !fd->prototype->portList)
        return false;
    for (auto* it : fd->items)
        if (it->kind == syntax::SyntaxKind::PortDeclaration)
            return false;
    return lawOn(536, "R11U536_FNBODYPARAM_OFF");
}

// § emptyFnBodyEndLabelBegin65 — a subroutine with a SYNTACTICALLY EMPTY body
// that is closed with `endfunction : <label>` carries, in golden, a vpiStmt:
// an EMPTY `begin` whose whole span IS THE LABEL'S TOKEN and whose only other
// field is the function's vpiFullName.  The corpus witness is the head of
// SimpleUVM (both modes) and Scoreboard at 575f51d:
//
//   544  protected virtual function void do_open(uvm_tr_stream stream,
//   545                                          time open_time,
//   546                                          string type_name);
//   547  endfunction : do_open
//        ^^^^^^^^^^^^^^^^^^^^^^  golden: begin @547:18-547:25 == `do_open`
//
// FOUR terms and NO others; each is a measured arm cell, not an assumption
// (b1_empty.sv, b2_scopes.sv, b3_taskport.sv — 47 subroutine cells between
// them):
//   * THE END LABEL MUST BE WRITTEN.  The block's span IS that label's token,
//     so an unlabelled `endfunction`/`endtask` leaves golden nothing to locate
//     and it emits none (c05/c07/c08/c20/e08 bare vs c01/c03/c04/c18 begin).
//     Spaces around the colon are irrelevant (`endfunction:d04_nospace`, d04;
//     `endtask: readmemh` is the corpus's own witness).
//   * THE BODY MUST BE SYNTACTICALLY EMPTY — `items` empty.  "No statements" is
//     NOT the test and would over-fire: a body holding only a variable
//     DECLARATION (c17, c21) or only a NULL STATEMENT `;` (d03) is golden-BARE
//     while our emitter gives all three of them a null body.
//   * THE CLASS CONSTRUCTOR IS EXCLUDED, unconditionally: c13 (portless), e22
//     (WITH a port) and e26 (out-of-body, with a port) are all golden-bare, so
//     the exclusion is not the port-list term below.  Surelog compiles the
//     constructor in compileClassConstructorDeclaration, the same split
//     § constructorBodyElementShift27 measures one node further along.
//   * A TASK ALSO NEEDS A NON-EMPTY tf_port_list; a FUNCTION never does.  This
//     is the term my first pass got WRONG and the whole-design per-cell audit
//     of SimpleUVM REFUTED: I wrote "FUNCTION only" off eight golden-bare task
//     cells, every one of which happened to be written `task foo();` — and
//     golden's `task uvm_reg_block::readmemh(string filename); endtask:
//     readmemh` HAS the begin.  b3 separates the two candidate discriminators
//     cell by cell: it is the PORT LIST, not out-of-body-ness (e06 OOB+port
//     fires, e10 OOB+portless bare, e01 in-body+port fires, e02 in-body
//     portless bare, and e03/e04/e09/e20/e21/e23/e24 fire in module, package,
//     interface, explicit-direction, `automatic` and `virtual` shapes).  Not
//     "portList present" but "ports NON-EMPTY": `task t();` and `task t;` are
//     both bare (e02, e28) while `function void f;` with no parens at all
//     fires (e27) — slang builds a FunctionPortList for written parens even
//     when it holds nothing.  The FUNCTION's analogue was tested and REFUTED:
//     a function with no written return type still fires (e12, e16, e19, e27).
// NOT in the gate, because each was measured to carry NO term: scope ($unit,
// module, interface, program, package, class, out-of-body definition),
// virtual / protected / static / automatic, the return type (void, explicit or
// omitted), the formals of a FUNCTION, and one-line vs multi-line layout.
const slang::syntax::NamedBlockClauseSyntax* UhdmExporter::emptyFnBodyEndLabel65(
    const SubroutineSymbol& sub) {
    if ((sub.flags & MethodFlags::Constructor) != MethodFlags::None)
        return nullptr;
    auto* syn = sub.getSyntax();
    if (!syn)
        return nullptr;
    // A TaskDeclaration shares this syntax NODE TYPE with a FunctionDeclaration,
    // which is why the task term below is read off the PORT LIST and not off the
    // node type.
    if (syn->kind != syntax::SyntaxKind::FunctionDeclaration &&
        syn->kind != syntax::SyntaxKind::TaskDeclaration)
        return nullptr;
    auto& fd = syn->as<syntax::FunctionDeclarationSyntax>();
    if (!fd.items.empty())
        return nullptr;
    if (sub.subroutineKind == SubroutineKind::Task &&
        (!fd.prototype->portList || fd.prototype->portList->ports.empty()))
        return nullptr;
    auto* ebn = fd.endBlockName;
    if (!ebn || ebn->name.range().start() == SourceLocation::NoLocation)
        return nullptr;
    return ebn;
}

const slang::ast::FormalArgumentSymbol* UhdmExporter::elabCallFormal(
    const slang::ast::ParameterSymbol& ps) {
    if (!elabCalledSubs) {
        elabCalledSubs.emplace();
        ElabCallScan scan(*elabCalledSubs, elabCallArgs);
        comp.getRoot().visit(scan);
    }
    auto it = elabCallArgs.find(&ps);
    return it == elabCallArgs.end() ? nullptr : it->second;
}

static void copyLoc(UHDM::BaseClass* dst, const UHDM::BaseClass* src) {
    if (dst->VpiFile().empty())
        dst->VpiFile(src->VpiFile());
    dst->VpiLineNo(src->VpiLineNo());
    dst->VpiColumnNo(src->VpiColumnNo());
    dst->VpiEndLineNo(src->VpiEndLineNo());
    dst->VpiEndColumnNo(src->VpiEndColumnNo());
}

// A packed-array typespec written over a vector TYPEDEF (`sha_word_t [7:0]`)
// owns a fresh NAMED element clone.  When the container takes a package's
// vpiInstance, Surelog stamps that clone too — the whole per-use family is
// resolved in the package's scope (PackedUnpackedIo).  An element that
// already carries an instance (its own home package) is left alone.
static void stampElemTsInstance(UHDM::typespec* t0, UHDM::instance* inst) {
    if (!t0 || !inst || t0->UhdmType() != UHDM::uhdmlogic_typespec)
        return;
    auto* et = ((UHDM::logic_typespec*)t0)->Elem_typespec();
    if (!et)
        return;
    auto* at = et->Actual_typespec();
    if (at && !at->VpiName().empty() && !at->Instance())
        at->Instance(inst);
}

// A QUEUE / DYNAMIC-array declaration (`C paths[$]`, `int d[]`) is the same
// array_var shape a fixed-size unpacked array takes, with vpiArrayType
// vpiQueueArray/vpiDynamicArray and an UNBOUNDED array_typespec range:
// [0 : $] (vpiUnboundedConst, size 1) for a queue, [0 : "unsized"]
// (vpiStringConst, size 0) for a dynamic array.  The element typespec is the
// declaration's own (makeTypespec looks through the array dims) and is SHARED
// by the reg and the array_typespec's Elem_typespec.  Surelog, probe-verified
// for class-handle and int elements (ClassVar / LocalScopeHierPath /
// ArrayMethodIterator), for subroutine locals and `begin` block locals alike
// (ApbSlave `svunit_testcase match[$]`).  Returns null when `vs` is not a
// queue or dynamic array.

// § classHomedTypeTsNoPkgInstance4 — a typespec whose TYPE is declared INSIDE A
// CLASS never carries a package `vpiInstance` in Surelog, whatever scope the
// DECLARATION that uses it sits in.
//
// The two facts meet in the array-local helpers because our emission creates ONE
// typespec per typedef and SHARES it: a class method's queue/assoc LOCAL stamps
// the home package (§ queueLocalElemTsInstance40 / § assocLocalArrayVar40, both
// correct for a PACKAGE-homed element type) onto the very object the class's own
// DATA MEMBER points at, and the data member is where uhdm-cmp reaches it.
//
// Measured cell for cell, the same program with the typedef inside the class vs
// in the package (grid q9/q10 for the queue arm, q11 for the associative arm):
//   class-homed typedef   golden `<null>`          ours (pristine) `TOP:p9`
//   package-homed typedef golden `ALL:p10 TOP:p10` ours `ALL:p10 TOP:p10`  PASS
// on the SAME declaration shape.  This is the head on BOTH BuildUVMPkg rows:
// `struct_typespec(m_inst_typename_alias_t)`, the element type of
// `uvm_default_factory::m_inst_aliases[$]`, stamped from that class's
// out-of-body method locals.
static bool classHomedType4(const Type* t) {
    if (!t)
        return false;
    if (const Scope* sc = t->getParentScope())
        if (sc->asSymbol().kind == SymbolKind::ClassType)
            return true;
    if (const Scope* sc = t->getCanonicalType().getParentScope())
        if (sc->asSymbol().kind == SymbolKind::ClassType)
            return true;
    return false;
}

// § tdArrLocalBareVar529 — the written type is a scoped name (`pk::t`).
bool tdArrScopedName529(const slang::ast::Symbol& v) {
    auto* dt = v.getDeclaredType();
    if (!dt)
        return false;
    const slang::syntax::DataTypeSyntax* ts = dt->getTypeSyntax();
    if (!ts || ts->kind != slang::syntax::SyntaxKind::NamedType)
        return false;
    const auto& n = ts->as<slang::syntax::NamedTypeSyntax>().name;
    return n && n->kind == slang::syntax::SyntaxKind::ScopedName;
}
// § tdArrLocalBareVar529 — the per-reference copy a typedef-named local
// binds (null: bind the listing object).
UHDM::typespec* UhdmExporter::tdArrUseCopy529(const slang::ast::Symbol& v, UHDM::typespec* listing) {
    if (!listing || listing->UhdmType() != UHDM::uhdmarray_typespec ||
        listing->VpiName().empty() || tdArrScopedName529(v))
        return nullptr;
    // The copy is UHDM's clone_tree of the listing object (Surelog's
    // compileTypespec of the typedef name), not copyArrayTypedefTs: that
    // builder shares the range bound operation and drops the element's
    // package vpiInstance (grid t05 read CMP_FAIL on it, EQUAL on this).
    UHDM::ElaboratorContext ctx(&s, false, /*muteErrors=*/true);
    auto* cp = (UHDM::array_typespec*)UHDM::clone_tree(listing, &ctx);
    if (!cp || cp == listing)
        return nullptr;
    std::string nm(listing->VpiName());
    if (auto k = nm.rfind("::"); k != std::string::npos)
        nm = nm.substr(k + 2);
    cp->VpiName(nm);
    cp->VpiParent(nullptr);
    if (!cp->Instance() || cp->Instance()->UhdmType() != UHDM::uhdmpackage)
        cp->Instance(nullptr);
    auto* al = s.MakeRef_typespec();
    al->VpiFullName(nm);
    al->VpiParent(cp);
    al->Actual_typespec(listing);
    cp->Typedef_alias(al);
    std::function<void(UHDM::any*, int)> rename = [&](UHDM::any* o, int d) {
        if (!o || d > 16)
            return;
        if (o->UhdmType() == UHDM::uhdmref_obj) {
            auto* r = (UHDM::ref_obj*)o;
            r->VpiFullName(nm + "." + std::string(r->VpiName()));
        }
        else if (o->UhdmType() == UHDM::uhdmoperation) {
            if (auto* os = ((UHDM::operation*)o)->Operands())
                for (auto* x : *os)
                    rename(x, d + 1);
        }
    };
    if (auto* rs = cp->Ranges())
        for (auto* r : *rs) {
            r->VpiParent(cp);
            rename((UHDM::any*)r->Left_expr(), 0);
            rename((UHDM::any*)r->Right_expr(), 0);
        }
    if (auto* er = cp->Elem_typespec()) {
        er->VpiFullName(nm);
        er->VpiParent(cp);
    }
    return cp;
}
// § nameBasedArrayTdDeclIsRefVar166 — THE FACTORY.  One `ref_var`, bound to
// the typedef's own typespec, in place of the whole array_var / element pair.
//
// The typespec is `makeTypespec(vs)` under `tfContext`, which is EXACTLY how
// `makeQueueDynArrayVar` below computes its ELEMENT typespec — so the OBJECT
// this law binds is the very object the element variable binds today, kind,
// name and span alike (measured: grid166 `g166_a_core` `pqVal166` and the
// corpus head both already read `array_typespec (<td>)` spanned AT THE
// TYPEDEF, which is what golden binds).  Only the VARIABLE changes.
UHDM::ref_var* UhdmExporter::makeNameBasedArrayTdRefVar166(
    const Symbol& vs, const std::string& afull, UHDM::any* parent,
    UHDM::instance* tsInst) {
    if (!nameBasedArrayTdDeclIsRefVar166(vs))
        return nullptr;
    // `tsInst` is taken so this factory has the SAME signature as the three
    // array factories it stands in front of, and is deliberately UNUSED - see
    // the vpiInstance note below.
    (void)tsInst;
    bool savedTfCtx166 = tfContext;
    tfContext = true;
    UHDM::typespec* ts166 = makeTypespec(vs);
    tfContext = savedTfCtx166;
    if (!ts166)
        return nullptr;
    // NO vpiInstance STAMP, and § classHomedTypeTsNoPkgInstance4 is the reason
    // rather than an exception to it: the object bound here is the TYPEDEF's
    // own typespec and the law's HOME GATE has already required that typedef
    // to live in a CLASS, which is exactly the `classHomedType4` case the
    // queue / associative factories suppress the stamp for.  Asking
    // `classHomedType4` about the ELEMENT instead (which is what those
    // factories do, because THEIR typespec is the element's) stamps the class
    // typedef's shared object with the enclosing PACKAGE for an OUT-OF-BODY
    // method — golden reads `<noinst>` on all four of `g166_d_home`'s
    // `oobVal166` / `oobNestVal166` cells, in both views.
    auto* rv166 = s.MakeRef_var();
    rv166->VpiName(vs.name);
    rv166->VpiFullName(afull);
    rv166->VpiParent(parent);
    setLoc(rv166, nameSpan(vs.location, vs.name));
    auto* rt166 = s.MakeRef_typespec();
    rt166->VpiFullName(afull);
    rt166->VpiParent(rv166);
    rt166->Actual_typespec(ts166);
    rv166->Typespec(rt166);
    return rv166;
}

// § cloneLocalArrayTsParented241 (r11u241, R11U241_CLONEARRTS_OFF; MiniAmiq
// d/t #68597, SeqDriver d/t #68553: `uvm_factory_queue_class
// sorted_override_queues[string];` in the importer's copy
// `svaunit_pkg::uvm_default_factory::print`) — an IMPORTER's copy of a
// subroutine is Surelog's deep clone of the home object (UHDM DeepClone): the
// clone of the local's ref_typespec clones its array_typespec and PARENTS it
// at that clone, where the home's array_typespec keeps no parent.  UHDM's
// VpiFullName() getter computes an empty full name from the parent chain, so
// the ref_typespecs under the clone's array_typespec (the element, the index
// and the associative marker constant's) read the local's full name
// (`svaunit_pkg::uvm_default_factory::print::sorted_override_queues`) in
// golden and nothing in ours, the home's reading nothing in both.  The law
// parents the clone's array_typespec at the local's ref_typespec, inside an
// importer copy only (`pkgImportCloneEmit`).  Grid
// tools/probe/r11u241repro/cases/AA.
// The parent is set DESIGN-FINAL (UhdmExporter exportDesign, after every
// drain): emission-time and drain-time walks read typespec parent chains, and
// setting it at the site moved an unrelated MiniAmiq typespec (a judge-visible
// name, measured on the law's first build).
// § pureVirtFormalSignKwTrim247 (r11u247, R11U247_PUREFORMAL_OFF; BuildUVMPkg
// d/t #91593, `pure virtual function void
// set_resource_pool_default_precedence(int unsigned precedence);` golden
// int_typespec 9187:66-9187:69, ours 9187:66-9187:78) — a formal of a PURE
// VIRTUAL prototype written WITHOUT its own direction keyword (and without
// const / var / static) has a builtin-keyword typespec located at the type
// KEYWORD alone: `int` of `int unsigned`, `bit` of `bit signed [3:0]`, the
// signing and the packed dimensions outside the span.  A formal written with
// a direction (`input int unsigned a`) spans the whole data type like every
// other ANSI formal (§ tfSigningSpanFollowsCompilePath200); an inherited
// direction does not count (`f3(input int unsigned a, int unsigned b)`: `b`
// takes the keyword).  Measured on functions and tasks, bare and
// macro-written, in packages and $unit (tests/probe/r11u247repro/cases/P).
// A non-pure method's formals and an extern prototype's are untouched.
static const slang::syntax::IntegerTypeSyntax*
pureProtoNoDirKw247(const slang::ast::FormalArgumentSymbol& arg) {
    const slang::syntax::SyntaxNode* fp = nullptr;
    for (auto* q = arg.getSyntax(); q; q = q->parent)
        if (q->kind == slang::syntax::SyntaxKind::FunctionPort) {
            fp = q;
            break;
        }
    if (!fp)
        return nullptr;
    auto& fps = fp->as<slang::syntax::FunctionPortSyntax>();
    if (fps.direction.valid() || fps.constKeyword.valid() ||
        fps.varKeyword.valid() || fps.staticKeyword.valid() || !fps.dataType)
        return nullptr;
    bool pure = false;
    for (const slang::syntax::SyntaxNode* p = fp->parent; p; p = p->parent) {
        if (p->kind == slang::syntax::SyntaxKind::ClassMethodPrototype) {
            for (auto q : p->as<slang::syntax::ClassMethodPrototypeSyntax>().qualifiers)
                if (q.kind == slang::parsing::TokenKind::PureKeyword)
                    pure = true;
            break;
        }
        if (p->kind == slang::syntax::SyntaxKind::ClassDeclaration)
            break;
    }
    if (!pure || !slang::syntax::IntegerTypeSyntax::isKind(fps.dataType->kind))
        return nullptr;
    return &fps.dataType->as<slang::syntax::IntegerTypeSyntax>();
}

std::vector<std::pair<UHDM::typespec*, UHDM::ref_typespec*>> g_cloneArrTs241;
std::vector<UHDM::task_func*> g_cloneTf241; // § cloneAggTsAtHomeListing241
// § cloneFixArrAggElemShared482 -- the array_typespecs of import-clone fixed
// arrays whose element took the shared typedef object (membership only, read
// by § cloneArrElemAggOwnCopy482 in UhdmExporter, never iterated).
std::set<const UHDM::typespec*> g_cloneFixArr482;
// § ownNamedAliasLocalIsRefVar484 (r11u484, R11U484_ALIASLOCAL_OFF; cases
// tools/probe/r11u484repro/cases/RV) -- the LOCAL-VARIABLE twin of
// § ownNamedAliasRetIsRefVar177 (src/EmitHelpers.h, the return variable).
// Surelog's compileVariable (CompileType.cpp, the slStringConst branch) asks
// component->getDataType(name)->getActual()->getTypespec() and only then
// reaches getSimpleVarFromTypespec (struct_var, enum_var, int_var, ...); a
// typedef whose own written base is a NAMED type (`typedef op_t op2_t;`,
// compileTypedef's DummyType branch) has no typespec yet while its OWN component
// compiles (bindTypedefs_ binds it after every component), so a subroutine
// local written as that bare alias name falls to the final branch: a bare
// `ref_var` carrying the compiled typespec.  Golden RV/rv01 (package free
// function, struct alias), rv05 (enum alias), rv06 (vector alias), rv07 (int
// alias), rv10 (alias of another package's struct), rv14 (the element of a
// fixed array), rv02 and rv09 (module function and task): `ref_var` in the
// DEFINITION listing; the package's elaborated (top) listing and every import
// clone compile after the bind and keep the resolved kind (rv01's top view,
// v11u482 VF/vf02's clones), an alias imported from another package resolves
// (rv03), and so does a package alias named from a class method (rv04).  The
// predicate is § 177's, asked about the local's written type: a bare
// identifier naming a typedef declared with a named base in the package (DEF
// listing only) or the module / interface / program the subroutine belongs
// to, not shadowed by an import, the base itself a typedef (never a class,
// type parameter or interface).  Abstains inside a class (except the package
// definition listing's own out-of-body copy of a method, which the package
// compiles: rv22) or a generate block.
static bool ownNamedAliasLocalIsRefVar484(const slang::ast::Symbol& fmv,
                                          const slang::ast::Type& ty,
                                          bool defPkgView, bool pkgClone) {
    using namespace slang::ast;
    auto* dt = fmv.getDeclaredType();
    if (!dt || ty.kind != SymbolKind::TypeAlias)
        return false;
    const slang::syntax::SyntaxNode* tsyn = dt->getTypeSyntax();
    if (!tsyn || tsyn->kind != slang::syntax::SyntaxKind::NamedType)
        return false;
    auto& nts = tsyn->as<slang::syntax::NamedTypeSyntax>();
    if (!nts.name || nts.name->kind != slang::syntax::SyntaxKind::IdentifierName)
        return false;
    const auto& ta = ty.as<TypeAliasType>();
    const slang::syntax::SyntaxNode* asyn = ta.getSyntax();
    if (!asyn || asyn->kind != slang::syntax::SyntaxKind::TypedefDeclaration)
        return false;
    auto& tds = asyn->as<slang::syntax::TypedefDeclarationSyntax>();
    if (!tds.type || tds.type->kind != slang::syntax::SyntaxKind::NamedType ||
        !tds.dimensions.empty())
        return false;
    // the base is itself a typedef (not a class, a type parameter or an
    // interface): only those reach getSimpleVarFromTypespec in golden's
    // resolved listings, and only those were measured
    const Type* tgtp = &ta.targetType.getType();
    // § namedBasePackedDimsLocalIsRefVar729 (r11u729,
    // R11U729_PACKEDALIASLOCAL_OFF; rows ParamUnpacked2DDefault,
    // param_2d_unpacked_default_map: `typedef ent_t [2**IdWidth-1:0] map_t;`
    // and the function local `map_t ret = '0;`) -- the typedef's written base
    // is a named typedef WITH packed dimensions (`typedef ent_t [3:0] map_t;`,
    // `typedef pk::ent_t [3:0] map_t;`, two dimensions alike): compileTypedef
    // takes the same DummyType branch for a named base whatever dimensions
    // follow it, so the local falls to compileVariable's final `ref_var` arm
    // (CompileType.cpp:421) exactly as for the bare alias of § 484.  Golden
    // pairs tools/probe/r11u729repro/CLAUSES: a named base with packed
    // dimensions is a `ref_var`, a keyword base with the same dimensions
    // (`logic [3:0][3:0]`) a `logic_var`; every other clause of § 484 (the
    // home, the generate-block and class abstentions, the import shadow)
    // stays as measured there.
    if (tgtp->kind == SymbolKind::PackedArrayType &&
        lawOn(729, "R11U729_PACKEDALIASLOCAL_OFF")) {
        while (tgtp->kind == SymbolKind::PackedArrayType)
            tgtp = &tgtp->as<PackedArrayType>().elementType;
    }
    const Type& tgt = *tgtp;
    if (tgt.kind != SymbolKind::TypeAlias)
        return false;
    auto* tgs = tgt.as<TypeAliasType>().getSyntax();
    if (!tgs || tgs->kind != slang::syntax::SyntaxKind::TypedefDeclaration)
        return false;
    auto ck = ta.getCanonicalType().kind;
    if (ck == SymbolKind::ClassType || ck == SymbolKind::VirtualInterfaceType ||
        ck == SymbolKind::TypeParameter)
        return false;
    if (!ownNamedAliasNameIsNotShadowing177v(ta))
        return false;
    const Scope* osc = ta.getParentScope();
    if (!osc)
        return false;
    const Symbol& owner = osc->asSymbol();
    bool viaCls = false;
    for (const Scope* sc = fmv.getParentScope(); sc; sc = sc->asSymbol().getParentScope()) {
        const Symbol& ss = sc->asSymbol();
        // the package definition listing's own out-of-body `C::m` copy is
        // compiled by the PACKAGE (§ 177's pkgClone, emitted during the top
        // pass; golden RV/rv22)
        if (ss.kind == SymbolKind::ClassType && pkgClone) {
            viaCls = true;
            continue;
        }
        if (ss.kind == SymbolKind::ClassType || ss.kind == SymbolKind::GenerateBlock ||
            ss.kind == SymbolKind::CompilationUnit)
            return false;
        if (ss.kind == SymbolKind::Package)
            return (viaCls || defPkgView) && &ss == &owner;
        if (ss.kind == SymbolKind::InstanceBody)
            return !viaCls && &ss == &owner;
    }
    return false;
}

// § cloneDeclOnlyTwinOwnObject458 — (subroutine, variable list position) of
// each repeated entry of an importer copy's declaration-only listing.
std::vector<std::pair<UHDM::task_func*, size_t>> g_cloneTwin458;
static void cloneLocalArrayTsParent241(bool importClone, UHDM::typespec* ats,
                                       UHDM::ref_typespec* art) {
    if (!importClone || !ats || !art || ats->VpiParent() ||
        !lawOn(241, "R11U241_CLONEARRTS_OFF"))
        return;
    g_cloneArrTs241.push_back({ats, art});
}

UHDM::array_var* UhdmExporter::makeQueueDynArrayVar(const Symbol& vs,
                                                    const std::string& afull,
                                                    UHDM::any* parent,
                                                    UHDM::instance* tsInst) {
    auto* dt0 = vs.getDeclaredType();
    if (!dt0)
        return nullptr;
    auto& qct0 = dt0->getType().getCanonicalType();
    if (qct0.kind != SymbolKind::QueueType &&
        qct0.kind != SymbolKind::DynamicArrayType)
        return nullptr;
    // § clsTdUnpackedNoDimLocalFlat747 (r11u747, R11U747_CLSTDFLAT_OFF; cases
    // tests/probe/r11u747repro/cases/C) — a local written `Owner::td` with NO
    // declarator dimension, whose class typedef is a queue or dynamic array
    // the local leaves unresolved (`t::q_t v;` with `typedef b q_t[$]`, UVM's
    // `uvm_resource_types::rsrc_sv_q_t svq;`), is NOT an array_var: Surelog's
    // compileVariable sees only the written `Owner::td` and writes the flat
    // class_var bound to the placeholder (golden c02 c26; ours an array_var
    // with a class_var element).  The flat local arm takes it.
    if (vs.getSyntax() && vs.getSyntax()->kind == syntax::SyntaxKind::Declarator &&
        vs.getSyntax()->as<syntax::DeclaratorSyntax>().dimensions.empty() &&
        !classScopedTdUnsupName11(vs).empty() &&
        lawOn(747, "R11U747_CLSTDFLAT_OFF")) {
        lawTrace(747, "§ clsTdUnpackedNoDimLocalFlat747", std::string(vs.name));
        return nullptr;
    }
    bool isQueue0 = qct0.kind == SymbolKind::QueueType;
    const Type* qelem0 = isQueue0 ? &qct0.as<QueueType>().elementType
                                  : &qct0.as<DynamicArrayType>().elementType;
    bool savedTfCtx0 = tfContext;
    tfContext = true;
    UHDM::typespec* elemTs = makeTypespec(vs);
    tfContext = savedTfCtx0;
    // § queueLocalElemTsInstance40 — the element typespec carries the same
    // vpiInstance the FIXED-array arm and the flat local already take: the
    // home PACKAGE for a package free function or an OUT-OF-BODY class method,
    // nothing for an IN-BODY one.  The earlier note here ("Surelog leaves a
    // class-method local's typespec unscoped") had only ever seen the in-body
    // spelling, where `tsInst` is null anyway; t57a measures BOTH halves in one
    // golden — `oob57::mQueue57`/`mDyn57` are `int_typespec@pk57` and
    // `inb57::iQueue57` is unscoped — and uhdm-cmp RECURSES a typespec's
    // Instance, so the missing stamp was a compared field.
    // § classHomedTypeTsNoPkgInstance4 gate (site 1 of 2) — see the predicate.
    if (elemTs && tsInst && !elemTs->Instance() && !classHomedType4(qelem0))
        elemTs->Instance(tsInst);
    // § classScopedTdDeclTsUnsupported11, SITE 4a of 5 (queue / dynamic) — the DECLARATOR-ARRAY
    // local.  Golden binds the SAME placeholder object to the array_typespec's
    // ELEMENT ref AND to the element variable's own ref (grid11 `g8`, all four
    // declarator forms, both directions), so the substitution is made on
    // `elemTs` itself — AFTER the vpiInstance stamp above, which golden's
    // placeholder never carries.
    if (auto* uts11 = makeScopedTdUnsupTs11(vs))
        elemTs = uts11;
    // § blockLocalTdDeclIsRefVarUnsupported155, SITE 3 of 6 — the QUEUE /
    // DYNAMIC-ARRAY element.  Same substitution point, same reason: golden's
    // placeholder sits on the ELEMENT (grid155 `warpQueue` / `warpDyn` /
    // `tongsQueue` / `tongsDyn`, both views), and the element VARIABLE becomes
    // a `ref_var` through `declArrayElemVarKind12`.  The vpiInstance stamp two
    // lines above has already run on the DISCARDED resolved typespec, so it is
    // re-applied here from the same `tsInst`.
    else if (auto* uts155 = makeStmtScopeTdUnsupTs155(vs)) {
        if (tsInst)
            uts155->Instance(importCopyTsInst ? importCopyTsInst : tsInst);
        elemTs = uts155;
    }
    // § clsTdQueueLocalCloneUnsupported446 — § classScopedTdImportCopyLocal-
    // Unsupported198's ARRAY spelling, its own stated residue (grid198 branch D
    // `dArr198`): inside an imported out-of-body CLASS METHOD clone, a queue or
    // dynamic-array local whose ELEMENT is a typedef declared in a class,
    // written bare, takes the placeholder on its element, named as written,
    // spanned at the written type name and instanced at the home package
    // (re-pointed at its elaborated view through importCopyTsFixups), the
    // same object on the array_typespec's element and the element variable.
    // Golden uvm_messaging_example: uvm_default_factory::
    // m_resolve_type_name_by_inst's `m_inst_typename_alias_t
    // type_alias_inst[$];` in messaging_pkg's two listings,
    // unsupported_typespec m_inst_typename_alias_t 2036:3 @uvm_pkg where ours
    // bound the class's struct_typespec (598:11); the scalar local of
    // set_inst_alias (1388) is § 198's and already equal.  Grid
    // tests/probe/r11u446repro/cases/QU.  Switch R11U446_CLSTDQLOCAL_OFF.
    else if (importCopyTsInst && pkgClassTfClone && qelem0 &&
             qelem0->kind == SymbolKind::TypeAlias &&
             lawOn(446, "R11U446_CLSTDQLOCAL_OFF")) {
        const Scope* ps446 = qelem0->as<TypeAliasType>().getParentScope();
        const syntax::DataTypeSyntax* tsyn446 = dt0->getTypeSyntax();
        if (ps446 &&
            (ps446->asSymbol().kind == SymbolKind::ClassType ||
             ps446->asSymbol().kind == SymbolKind::GenericClassDef) &&
            tsyn446 && tsyn446->kind == syntax::SyntaxKind::NamedType)
            if (const syntax::NameSyntax* n446 =
                    tsyn446->as<syntax::NamedTypeSyntax>().name;
                n446 && n446->kind == syntax::SyntaxKind::IdentifierName) {
                auto* uts446 = s.MakeUnsupported_typespec();
                uts446->VpiName(std::string(
                    n446->as<syntax::IdentifierNameSyntax>().identifier.valueText()));
                setLoc(uts446, tsyn446->sourceRange());
                uts446->Instance(importCopyTsInst);
                if (importCopyTsCollect)
                    importCopyTsCollect->push_back(uts446);
                elemTs = uts446;
                lawTrace(446, "clsTdQueueLocalCloneUnsupported446",
                         std::string(vs.name) + " " +
                             std::string(uts446->VpiName()));
            }
    }
    auto* av = s.MakeArray_var();
    av->VpiName(vs.name);
    av->VpiFullName(afull);
    av->VpiParent(parent);
    av->VpiArrayType(isQueue0 ? vpiQueueArray : vpiDynamicArray);
    setLoc(av, nameSpan(vs.location, vs.name));
    // The unsized dim: `[$]` for a queue, `[]` for a dynamic array.  Surelog
    // spans the array_typespec from the NAME through the end of that dim's
    // RANGE — the `$` token for a queue, the whole `[]` for a dynamic array.
    const syntax::VariableDimensionSyntax* qdim0 = nullptr;
    if (auto dsyn0 = vs.getSyntax();
        dsyn0 && dsyn0->kind == syntax::SyntaxKind::Declarator)
        for (auto dim0 : dsyn0->as<syntax::DeclaratorSyntax>().dimensions)
            qdim0 = dim0;
    SourceRange qrng0(vs.location, vs.location + vs.name.size());
    if (qdim0) {
        auto ds0 = qdim0->sourceRange();
        qrng0 = isQueue0 ? SourceRange(ds0.start() + 1, ds0.end() - 1) : ds0;
    }
    auto* ats = s.MakeArray_typespec();
    setLoc(ats, SourceRange(vs.location, qrng0.end()));
    auto* rng0 = s.MakeRange();
    rng0->VpiParent(ats);
    setLoc(rng0, qrng0);
    auto* lc0 = s.MakeConstant();
    lc0->VpiParent(rng0);
    lc0->VpiDecompile("0");
    lc0->VpiSize(64);
    lc0->VpiValue("UINT:0");
    lc0->VpiConstType(vpiUIntConst);
    if (!isQueue0)
        setLoc(lc0, SourceRange(qrng0.start(), qrng0.start() + 1));
    rng0->Left_expr(lc0);
    auto* rc0 = s.MakeConstant();
    rc0->VpiParent(rng0);
    if (isQueue0) {
        rc0->VpiDecompile("$");
        rc0->VpiSize(1);
        rc0->VpiValue("STRING:$");
        rc0->VpiConstType(vpiUnboundedConst);
        setLoc(rc0, qrng0);
    }
    else {
        rc0->VpiDecompile("unsized");
        rc0->VpiSize(0);
        rc0->VpiValue("STRING:unsized");
        rc0->VpiConstType(vpiStringConst);
        setLoc(rc0, SourceRange(qrng0.start(), qrng0.start() + 1));
    }
    rng0->Right_expr(rc0);
    auto* rvec0 = s.MakeRangeVec();
    rvec0->push_back(rng0);
    ats->Ranges(rvec0);
    auto* ert0 = s.MakeRef_typespec();
    ert0->VpiParent(ats);
    ert0->Actual_typespec(elemTs);
    ats->Elem_typespec(ert0);
    auto* art0 = s.MakeRef_typespec();
    art0->VpiFullName(afull);
    art0->VpiParent(av);
    art0->Actual_typespec(ats);
    av->Typespec(art0);
    // § cloneLocalArrayTsParented241 — the queue / dynamic site (law at the
    // associative site below).
    cloneLocalArrayTsParent241(pkgImportCloneEmit, ats, art0);
    // § declArrayElemKindIsDeclKind12, SITE 1 of 4 (queue / dynamic) — the
    // element variable is the SCALAR variable Surelog's compileStmt builds from
    // the DATA-TYPE node and then re-parents under the array_var, so it takes
    // r10sd10's answer for the declaration's WRITTEN base type.  grid12 `h1`.
    auto* reg0 = makeDeclArrayElemVar12(s, vs, *qelem0,
                                        stmtScopeTdDegrades155(vs));
    reg0->VpiParent(av);
    reg0->VpiFullName(afull);
    setLoc(reg0, nameSpan(vs.location, vs.name));
    auto* rrt0 = s.MakeRef_typespec();
    rrt0->VpiFullName(afull);
    rrt0->VpiParent(reg0);
    rrt0->Actual_typespec(elemTs);
    reg0->Typespec(rrt0);
    // § typeParamRetIsRefVar58 — no vpiSigned on a ref_var; the same repeat of
    // the law as the block-item array factory at ~4428.  § declArrayElemKind-
    // IsDeclKind12 joins the same guard: Surelog's paClass_scope / bare-name
    // FALLBACKS compute no signedness at all, so a `class_var` / `ref_var`
    // minted by that law must not carry the flag either.
    // § declArrayElemVarSignedIsAtomKeyword129, SITE 1 of 4 (queue /
    // dynamic) — the flag is the WRITTEN base-type keyword's, not the
    // element type's.  Law + Surelog citations: EmitHelpers.h.
    reg0->VpiSigned(declArrayElemVarSigned129(vs, *qelem0) &&
                    !typeParamVarIsRefVar58(*qelem0) &&
                    declArrayElemVarKind12(vs, stmtScopeTdDegrades155(vs)) ==
                        TdLocalVarKind10::Resolved);
    auto* rv0 = s.MakeVariablesVec();
    rv0->push_back(reg0);
    av->Variables(rv0);
    // A foreach over this queue / dynamic array binds THIS array_typespec
    // (its loop variables still take the ELEMENT type — probe r10c4_p6).
    arrayVarArrayTs[&vs] = ats;
    return av;
}

// § assocLocalArrayVar40 — a BODY-LOCAL ASSOCIATIVE array is an `array_var`
// with its ELEMENT variable under vpiReg and an array_typespec carrying one
// range per written dimension, exactly like the queue / dynamic / fixed forms
// above.  We were emitting the ELEMENT type as a flat variable instead, which
// is 91 of the 383 right-NAME/wrong-UHDM-TYPE rows on all four UVM-4 tests —
// `bit pred_of_succ[uvm_phase]`, `int visited[uvm_phase]`,
// `uvm_port_component_base provided_to_port_list[string]`, every one of them a
// body local of an OUT-OF-BODY class method, every one of them `array_var` in
// golden and `logic_var` in ours.  Decoded on tools/probe/r10uvm40repro/t57a,
// which carries all five declaration forms and both negatives in ONE golden:
//
//   * REACH is every BLOCK-ITEM body — out-of-body class method, in-body class
//     method, package free function, task, nested `begin`, module subroutine.
//     The § blockItems9 TF-ITEM production is the negative: t57a's paren-less
//     `function void iNoParen57;` keeps a flat ELEMENT variable (`int npa` ->
//     int_var), so the caller applies the same gate the queue arm already has.
//   * The RANGE FORM follows Surelog's GRAMMAR, the same split
//     § assocIoRange9 decoded for an associative FORMAL: an index written as a
//     type KEYWORD (`[string]`, `[int]`) is paAssociative_dimension — a
//     `UINT:0 : STRING:associative` marker whose right constant carries the
//     index typespec — while an index written as a NAME (`[uvm_phase]`,
//     `[key57]`) parses as a constant_expression, i.e. a SIZE, and becomes the
//     ordinary `<name> - 1` decrement (an operation vpiSubOp over a ref_obj
//     and an INT:1) with NO vpiIndexTypespec at all.
//   * ...and only the ELABORATED package listing promotes the NAME spelling
//     back to the associative form (vpiArrayType 3 + vpiIndexTypespec).  t57a
//     measures BOTH halves of that: `oob57::mAssocCls57::acls`,
//     `tAssoc57::taq` and `fAssocCls57::facls` are size-model in the DEF
//     listing and assoc-model in the ELAB one, while a NESTED-`begin` local
//     (`fBlkAssoc57::bacls`) and an IN-BODY class method's local
//     (`inb57::iAssocCls57::iacls`) stay size-model in every view — Surelog's
//     ElaborationStep array_var pass reaches a package task_func's own
//     vpiVariables and nothing deeper.  `promoteNamed` IS that gate.
//   * the ELEMENT and INDEX typespecs carry the same vpiInstance the flat
//     local already took (the package for an out-of-body method, nothing for
//     an in-body one) — a compared field, since uhdm-cmp recurses Instance().
//
// Returns null for anything that is not an all-associative declaration; a
// MIXED shape (`int a[string][2]`) is deliberately left to the old path
// because no golden measures it.
// § assocIdxNameHoistNet135 — ONE pool push for ONE associative dimension whose
// index type was written as a NAME.  `ref` is the visible `ref_obj` of the SIZE
// model, or NULL for a dimension the elaborated listing promoted to the
// associative form (Surelog's own reference for that site is orphaned by
// `CompileHelper::compileRanges` and never reaches its database — it still
// mints and spans the wire, and that is the whole reason a ref-less entry
// exists).  The gate is `hoistHomePkg117()` and nothing else: an in-body class
// member's names belong to the CLASS component, whose late-binding list
// `UhdmWriter.cpp:1067` never walks.  The two-vector choice and the staging
// flush are § pkgFreeSubRefVarHoistNet117's own, unchanged.
void UhdmExporter::hoistAssocIdxName135(UHDM::ref_obj* ref,
                                        std::string_view name,
                                        slang::SourceRange range) {
    const Symbol* home135 = hoistHomePkg117();
    if (!home135 || name.empty())
        return;
    auto& pool135 = (inClassBodyEmit && classBodyHomePkg75)
                        ? classPropRefs
                        : pkgFreeSubPropRefs117;
    pool135.push_back({ref, std::string(name), range, home135});
}

// The r11u183 switches (tools/probe/r11u183dec/README.md): every r11u183 law
// reads its own R11U183_<LAW>_OFF switch; R11U183_OFF drops all of them.
// R11U183_TRACE=<dir> names every firing of an r11u183 law (the mover
// census): one file per process, `<dir>/<pid>.<unit>`, its first line the
// `-o` database path read off the command line, then one law name per firing.
static void tr183TF(const char* law) {
    static FILE* tf = lawTraceFile(183, "TF");
    if (tf) {
        fprintf(tf, "%s\n", law);
        fflush(tf);
    }
}

UHDM::array_var* UhdmExporter::makeAssocArrayVar(const Symbol& vs,
                                                 const std::string& afull,
                                                 UHDM::any* parent,
                                                 UHDM::instance* tsInst,
                                                 bool promoteNamed) {
    auto* dt0 = vs.getDeclaredType();
    if (!dt0)
        return nullptr;
    if (dt0->getType().getCanonicalType().kind !=
        SymbolKind::AssociativeArrayType)
        return nullptr;
    // Every associative dimension, outermost first, and the innermost element.
    std::vector<const Type*> aidx;
    const Type* elem0 = &dt0->getType();
    for (;;) {
        auto& cc0 = elem0->getCanonicalType();
        if (cc0.kind != SymbolKind::AssociativeArrayType)
            break;
        aidx.push_back(cc0.as<AssociativeArrayType>().indexType);
        elem0 = &cc0.as<AssociativeArrayType>().elementType;
    }
    if (aidx.empty())
        return nullptr;
    switch (elem0->getCanonicalType().kind) {
        case SymbolKind::FixedSizeUnpackedArrayType:
        case SymbolKind::DynamicArrayType:
        case SymbolKind::QueueType:
            // § clsTdUnpackedElemAssocVar747 (r11u747, R11U747_CLSTDASSOC_OFF;
            // cases tests/probe/r11u747repro/cases/C) — an associative local
            // whose element is a CLASS typedef of an unpacked array that the
            // local's compile order leaves unresolved (`t::q_t all[int];`
            // with `typedef b q_t[$]` in a later-sorting class: UVM's
            // uvm_resource_pool::sort_by_precedence) is the same array_var
            // as for any element: Surelog's compileVariable reads the
            // written `t::q_t` as a class_var (CompileType.cpp, the
            // paClass_scope arm) and wraps it in the declarator's associative
            // array (golden c09 c10 c11: array_var, vpiArrayType 3, the
            // declarator's own array_typespec, a class_var element), where
            // ours left a logic_var.  A typedef the local resolves (c12, bare
            // or early-sorting owner) abstains.
            if (declArrayElemVarKind12(vs, stmtScopeTdDegrades155(vs)) ==
                    TdLocalVarKind10::ClassVar &&
                lawOn(747, "R11U747_CLSTDASSOC_OFF")) {
                lawTrace(747, "§ clsTdUnpackedElemAssocVar747", std::string(vs.name));
                break;
            }
            return nullptr;
        default:
            break;
    }
    // The declarator's written dimensions, so each range and index typespec is
    // spanned at the `[...]` it came from and the KEYWORD/NAME split can be
    // read off the selector's syntax kind (the same test emitAssocDims makes).
    std::vector<const syntax::VariableDimensionSyntax*> dims;
    if (auto dsyn0 = vs.getSyntax();
        dsyn0 && dsyn0->kind == syntax::SyntaxKind::Declarator)
        for (auto d0 : dsyn0->as<syntax::DeclaratorSyntax>().dimensions)
            dims.push_back(d0);
    auto selOf = [&](size_t i) -> const syntax::ExpressionSyntax* {
        if (i >= dims.size())
            return nullptr;
        auto* d0 = dims[i];
        if (!d0->specifier)
            return nullptr;
        auto* rd0 =
            d0->specifier->as_if<syntax::RangeDimensionSpecifierSyntax>();
        if (!rd0 || rd0->selector->kind != syntax::SyntaxKind::BitSelect)
            return nullptr;
        return rd0->selector->as<syntax::BitSelectSyntax>().expr.get();
    };
    auto namedIdx0 = [&](size_t i) {
        auto* e0 = selOf(i);
        return e0 && (e0->kind == syntax::SyntaxKind::IdentifierName ||
                      e0->kind == syntax::SyntaxKind::ScopedName);
    };
    // § assocIdxNameHoistNet135 — the index NAME exactly as written, which is
    // the name Surelog's `compileExpression` gives the `ref_obj` it mints for
    // the bracket text and therefore the name of the implicit wire.
    auto idxName135 = [&](size_t i) {
        std::string n135;
        auto* e0 = selOf(i);
        if (!e0)
            return n135;
        if (e0->kind == syntax::SyntaxKind::IdentifierName)
            n135 = std::string(
                e0->as<syntax::IdentifierNameSyntax>().identifier.valueText());
        else {
            n135 = e0->toString();
            while (!n135.empty() && std::isspace((unsigned char)n135.front()))
                n135.erase(n135.begin());
            while (!n135.empty() && std::isspace((unsigned char)n135.back()))
                n135.pop_back();
        }
        return n135;
    };
    // Is dimension i compiled as an ASSOCIATIVE dimension here?  A keyword
    // always is; a NAME only in the promoted (elaborated-listing) view.
    auto assocDim0 = [&](size_t i) { return !namedIdx0(i) || promoteNamed; };
    bool savedTfCtx0 = tfContext;
    tfContext = true;
    UHDM::typespec* elemTs = makeTypespec(vs);
    tfContext = savedTfCtx0;
    // § classHomedTypeTsNoPkgInstance4 gate (site 2 of 2) — the ASSOCIATIVE arm,
    // measured separately (grid q11) rather than generalised from the queue arm.
    if (elemTs && tsInst && !elemTs->Instance() && !classHomedType4(elem0))
        elemTs->Instance(tsInst);
    // § classScopedTdDeclTsUnsupported11, SITE 4b of 5 (associative) — the DECLARATOR-ARRAY
    // local.  Golden binds the SAME placeholder object to the array_typespec's
    // ELEMENT ref AND to the element variable's own ref (grid11 `g8`, all four
    // declarator forms, both directions), so the substitution is made on
    // `elemTs` itself — AFTER the vpiInstance stamp above, which golden's
    // placeholder never carries.
    if (auto* uts11 = makeScopedTdUnsupTs11(vs))
        elemTs = uts11;
    // § blockLocalTdDeclIsRefVarUnsupported155, SITE 4 of 6 — the ASSOCIATIVE
    // element (grid155 `warpAssoc` / `tongsAssoc`, both views).
    else if (auto* uts155 = makeStmtScopeTdUnsupTs155(vs)) {
        if (tsInst)
            uts155->Instance(importCopyTsInst ? importCopyTsInst : tsInst);
        elemTs = uts155;
    }
    auto* av = s.MakeArray_var();
    av->VpiName(vs.name);
    av->VpiFullName(afull);
    av->VpiParent(parent);
    av->VpiArrayType(assocDim0(0) ? vpiAssocArray : vpiStaticArray);
    setLoc(av, nameSpan(vs.location, vs.name));
    auto* ats = s.MakeArray_typespec();
    {
        // Through the CLOSING bracket of the last written dimension — one
        // short of it while the leading dimension is still the un-promoted
        // SIZE form, which is where Surelog's two compiles differ.
        SourceLocation aEnd0 = vs.location + vs.name.size();
        if (!dims.empty())
            aEnd0 = dims.back()->sourceRange().end() -
                    (assocDim0(0) ? 0 : 1);
        setLoc(ats, SourceRange(vs.location, aEnd0));
    }
    auto* rs0 = s.MakeRangeVec();
    for (size_t i0 = 0; i0 < aidx.size(); i0++) {
        auto* d0 = i0 < dims.size() ? dims[i0] : nullptr;
        auto* sx0 = selOf(i0);
        auto* r0 = s.MakeRange();
        r0->VpiParent(ats);
        if (d0)
            setLoc(r0, d0->sourceRange());
        auto* lc0 = s.MakeConstant();
        lc0->VpiParent(r0);
        lc0->VpiDecompile("0");
        lc0->VpiSize(64);
        lc0->VpiValue("UINT:0");
        lc0->VpiConstType(vpiUIntConst);
        r0->Left_expr(lc0);
        // § assocPromotedBoundAtBracket183 (r11u183, R11U183_RANGEFILE_OFF) —
        // a NAME index the elaborated listing PROMOTES is built by
        // CompileHelper::compileRanges' reduce branch (CompileExpression.cpp,
        // the `rexp` ref_obj + compileTypespec arm), which populates BOTH
        // marker constants from the Packed_dimension node and then writes
        // VpiEndColumnNo(Column + 1): file, line and column of the `[`, one
        // column wide.  The keyword form (paAssociative_dimension arm) leaves
        // both constants unlocated, as the size model does.
        // Its own switch R11U183_ASSOCBRACKET_OFF (r11u186), beside the
        // family's R11U183_RANGEFILE_OFF.
        // § assocBracketPkgOnly186 (r11u186) — the refinement found on the
        // r11u183 grid (a/c18) and this pass's (A n05-n07): a `$unit` class
        // or subroutine (no package above the declaration) is compiled
        // without the elaborated listing that promotes the NAME index, so
        // golden leaves both markers unlocated there (c18 `bit m[e]` in
        // `function void c::f()`, golden `constant` with no location, the
        // law 6:9-6:10); only a declaration inside a package takes the
        // bracket.  Switch R11U186_ASSOCPKG_OFF.
        bool inPkg186 = true;
        if (lawOn(186, "R11U186_ASSOCPKG_OFF")) {
            inPkg186 = false;
            for (auto* sc186 = vs.getParentScope(); sc186;
                 sc186 = sc186->asSymbol().getParentScope())
                if (sc186->asSymbol().kind == SymbolKind::Package) {
                    inPkg186 = true;
                    break;
                }
        }
        const bool atBracket183 = d0 && namedIdx0(i0) && assocDim0(i0) &&
                                  lawOn(183, "R11U183_RANGEFILE_OFF") &&
                                  lawOn(183, "R11U183_ASSOCBRACKET_OFF") &&
                                  (inPkg186 ||
                                   (lawTrace(186, "assocBracketPkgOnly186", std::string(vs.name)),
                                    false));
        if (atBracket183) {
            tr183TF("assocPromotedBoundAtBracket183");
            setLoc(lc0, SourceRange(d0->sourceRange().start(),
                                    d0->sourceRange().start() + 1));
        }
        // The index typespec of this dimension, spanned at its selector.
        UHDM::typespec* its0 = nullptr;
        if (assocDim0(i0) && aidx[i0])
            if ((its0 = assocIndexTs(*aidx[i0], vs))) {
                // § sharedAliasNoStamp41 — a TYPEDEF-NAME index resolves to
                // the ONE shared typespec object every user of that typedef
                // points at, and golden USES IT AS IT STANDS: t58a's promoted
                // `int ab[b8]` index is `bit_typespec (b8) @31:11` — the
                // typedef's own span, name and vpiInstance — while pass 40
                // re-spanned it to the `[b8]` bracket and thereby moved a
                // module-level `pkb::b8 t` and every other user with it.  So
                // NONE of the three stamps below may touch a shared alias, and
                // the test is POINTER IDENTITY against the typedef registries
                // (EITHER view), not the index type's canonical kind — a
                // KIND:NAME test cannot answer an IDENTITY question.
                // `typedef int myint` is
                // canonically a PredefinedIntegerType and sailed through the
                // kind guard this replaces (measured: 6 `myint` occurrences
                // re-spanned to 60:12).
                // § arrayElemTdClone42 widens the same guard by one predicate:
                // a per-declaration named clone is not registry-shared, yet
                // golden keeps it at the TYPEDEF's span and shares it with the
                // array_var's element `reg`.
                const bool shared0 = isSharedAliasTs(*aidx[i0], its0) ||
                                     isTdVecClone42(its0);
                if (!shared0) {
                    if (sx0)
                        setLoc(its0, sx0->sourceRange());
                    else if (d0)
                        setLoc(its0,
                               SourceRange(d0->sourceRange().start() + 1,
                                           d0->sourceRange().end() - 1));
                    if (tsInst && !its0->Instance())
                        its0->Instance(tsInst);
                    // An `[int]`-style index keeps its SIGN.
                    // predefIntTypespec deliberately drops vpiSigned because
                    // the io_decl / local copy Surelog hands back is the
                    // unsigned-looking one (PreprocFunc), but the INDEX
                    // typespec of an associative dimension carries it — t57a
                    // `mAssocInt57::aint`, where it was the last cmp
                    // difference left in the arm.
                    if (aidx[i0]->getCanonicalType().kind ==
                            SymbolKind::PredefinedIntegerType &&
                        aidx[i0]->isSigned() &&
                        its0->UhdmType() == UHDM::uhdmint_typespec)
                        ((UHDM::int_typespec*)its0)->VpiSigned(true);
                }
            }
        if (!assocDim0(i0)) {
            // The SIZE model: `<name> - 1`, exactly as § assocIoRange9 builds
            // it for an associative formal written the same way.
            if (sx0)
                setLoc(r0, sx0->sourceRange());
            auto* op0 = s.MakeOperation();
            op0->VpiParent(r0);
            op0->VpiOpType(vpiSubOp);
            auto* ops0 = s.MakeAnyVec();
            auto* ro0 = s.MakeRef_obj();
            ro0->VpiParent(op0);
            std::string in0;
            if (sx0) {
                setLoc(op0, sx0->sourceRange());
                setLoc(ro0, sx0->sourceRange());
                if (sx0->kind == syntax::SyntaxKind::IdentifierName)
                    in0 = std::string(sx0->as<syntax::IdentifierNameSyntax>()
                                          .identifier.valueText());
                else {
                    in0 = sx0->toString();
                    while (!in0.empty() &&
                           std::isspace((unsigned char)in0.front()))
                        in0.erase(in0.begin());
                    while (!in0.empty() &&
                           std::isspace((unsigned char)in0.back()))
                        in0.pop_back();
                }
            }
            ro0->VpiName(in0);
            // § assocIdxNameHoistNet135 — the SIZE model keeps the reference,
            // so this entry BINDS it to the hoisted wire.
            if (sx0 && aidx[i0] && assocIdxNameHoistable135(*aidx[i0], sx0))
                hoistAssocIdxName135(ro0, in0, sx0->sourceRange());
            ops0->push_back(ro0);
            auto* one0 = s.MakeConstant();
            one0->VpiValue("INT:1");
            one0->VpiConstType(vpiIntConst);
            one0->VpiSize(64);
            ops0->push_back(one0);
            op0->Operands(ops0);
            r0->Right_expr(op0);
        }
        else {
            // § assocIdxNameHoistNet135 — the elaborated listing PROMOTED this
            // dimension, so Surelog's reference for it is orphaned: a REF-LESS
            // pool entry, which mints and spans the wire and binds nothing.
            if (sx0 && aidx[i0] && assocIdxNameHoistable135(*aidx[i0], sx0))
                hoistAssocIdxName135(nullptr, idxName135(i0),
                                     sx0->sourceRange());
            auto* rc0 = s.MakeConstant();
            rc0->VpiParent(r0);
            rc0->VpiDecompile("associative");
            rc0->VpiSize(0);
            rc0->VpiValue("STRING:associative");
            rc0->VpiConstType(vpiStringConst);
            // § assocPromotedBoundAtBracket183 — the right marker too.
            if (atBracket183)
                setLoc(rc0, SourceRange(d0->sourceRange().start(),
                                        d0->sourceRange().start() + 1));
            if (its0) {
                auto* irt0 = s.MakeRef_typespec();
                irt0->VpiParent(rc0);
                irt0->Actual_typespec(its0);
                rc0->Typespec(irt0);
            }
            r0->Right_expr(rc0);
        }
        // vpiIndexTypespec is the OUTERMOST dimension's index type only.
        if (i0 == 0 && its0) {
            auto* xrt0 = s.MakeRef_typespec();
            xrt0->VpiParent(ats);
            xrt0->Actual_typespec(its0);
            ats->Index_typespec(xrt0);
        }
        rs0->push_back(r0);
    }
    ats->Ranges(rs0);
    auto* ert0 = s.MakeRef_typespec();
    ert0->VpiParent(ats);
    ert0->Actual_typespec(elemTs);
    ats->Elem_typespec(ert0);
    auto* art0 = s.MakeRef_typespec();
    art0->VpiFullName(afull);
    art0->VpiParent(av);
    art0->Actual_typespec(ats);
    av->Typespec(art0);
    // § cloneLocalArrayTsParented241 — the associative site.
    cloneLocalArrayTsParent241(pkgImportCloneEmit, ats, art0);
    // § declArrayElemKindIsDeclKind12, SITE 2 of 4 (associative).  grid12 `h1`.
    auto* reg0 = makeDeclArrayElemVar12(s, vs, *elem0,
                                        stmtScopeTdDegrades155(vs));
    reg0->VpiParent(av);
    reg0->VpiFullName(afull);
    setLoc(reg0, nameSpan(vs.location, vs.name));
    auto* rrt0 = s.MakeRef_typespec();
    rrt0->VpiFullName(afull);
    rrt0->VpiParent(reg0);
    rrt0->Actual_typespec(elemTs);
    reg0->Typespec(rrt0);
    // § typeParamRetIsRefVar58 + § declArrayElemKindIsDeclKind12 — see the
    // queue arm's note; the same two guards, for the same reason.
    // § declArrayElemVarSignedIsAtomKeyword129, SITE 2 of 4 (associative)
    // — THIS is the BuildUVMPkg head: `uvm_check_e field_check_restore
    // [uvm_reg_field]`, an int-based enum typedef whose element enum_var
    // golden leaves unsigned.  Law + Surelog citations: EmitHelpers.h.
    reg0->VpiSigned(declArrayElemVarSigned129(vs, *elem0) &&
                    !typeParamVarIsRefVar58(*elem0) &&
                    declArrayElemVarKind12(vs, stmtScopeTdDegrades155(vs)) ==
                        TdLocalVarKind10::Resolved);
    auto* rv0 = s.MakeVariablesVec();
    rv0->push_back(reg0);
    av->Variables(rv0);
    // § foreachAssocLocalSharesDeclTs183 (r11u183, R11U183_UARANGE_OFF) — a
    // foreach over this associative local binds THIS array_typespec (ranges,
    // bound constants, index and element refs), as the queue arm above does:
    // golden's ref_var 'predecessors' in uvm_phase::get_adjacent_predecessor_
    // nodes is the declaration's own object (uvm_pkg.sv 34544:8-31), where the
    // drain's fallback minted a bare, rangeless array_typespec (map N0142).
    // Grid tools/probe/r11u183dec/cases/d f01, f02, f06.
    // Only a listing that compiled EVERY dimension associatively (a NAME
    // index is promoted in the elaborated listing alone): the definition
    // listing's size-model object is not the one golden binds (grid d f01).
    bool allAssoc183 = true;
    for (size_t i183 = 0; i183 < aidx.size(); i183++)
        if (!assocDim0(i183))
            allAssoc183 = false;
    if (allAssoc183 && lawOn(183, "R11U183_UARANGE_OFF")) {
        tr183TF("foreachAssocLocalSharesDeclTs183");
        arrayVarArrayTs[&vs] = ats;
    }
    return av;
}

void UhdmExporter::emitTaskFuncs(const Scope& body, UHDM::BaseClass* m,
                                 const std::string& prefix, DefInfo* info,
                                 bool sharedScope, const Symbol* onlySub) {
    bool genScope = m->UhdmType() == UHDM::uhdmgen_scope;
    bool designScope = m->UhdmType() == UHDM::uhdmdesign;
    bool classScope = m->UhdmType() == UHDM::uhdmclass_defn;
    // Packages (and classes) use :: separators below the function name too.
    bool pkgScope = prefix.size() >= 2 && prefix.compare(prefix.size() - 2, 2, "::") == 0;
    std::string sep = pkgScope ? "::" : ".";
    auto* savedPkgInst = pkgScopeInst;
    pkgScopeInst = (pkgScope && !classScope) ? (UHDM::instance*)m : nullptr;
    // The package these subroutines live in (null outside a package).
    const Symbol* homePkgSym =
        (pkgScope && !classScope) ? &body.asSymbol() : nullptr;
    // True when `ts0` IS the shared typedef object of a type declared in a
    // DIFFERENT package (`other_pkg::T` used here without an import clone).
    // Surelog creates that object once, in its declaring package, and the
    // using package neither re-instances nor relocates it — PackFunc's
    // b::foo_bar_t named by package aa's function. A freshly minted clone is
    // NOT the shared object and still takes this package's stamp.
    auto foreignSharedTs = [&](const Symbol& declSym,
                               const UHDM::typespec* ts0) {
        if (!ts0 || !foreignPkgTypedef(declSym, homePkgSym))
            return false;
        const auto* ty0 = &declSym.getDeclaredType()->getType();
        if (auto i0 = typedefTs.find(ty0);
            i0 != typedefTs.end() && i0->second == ts0)
            return true;
        auto t0 = pkgTopTypedefTs.find((const void*)ty0);
        return t0 != pkgTopTypedefTs.end() && t0->second == ts0;
    };
    // A use in the DEF pass binds the def-listing object because the home
    // package's ELABORATED listing does not exist yet (packages are emitted
    // def-pass-first). Surelog binds the elaborated object in BOTH views —
    // the same rule makeTypespec already applies to signal uses — so record
    // the ref and re-point it once the top listings are built (PackFunc).
    auto deferForeignTopTs = [&](const Symbol& declSym, UHDM::ref_typespec* rt0,
                                 const UHDM::typespec* ts0) {
        if (pkgTopEmit || !rt0 || !foreignSharedTs(declSym, ts0))
            return;
        pkgForeignTsTopFixups.emplace_back(
            rt0, &declSym.getDeclaredType()->getType());
    };
    auto* tfs = s.MakeTask_funcVec();
    // Captured here: the body-statement local below shadows `body`.
    const Symbol* scopeSym9 = &body.asSymbol();
    // ---------------------------------------------------------------- items
    // Ordinarily a scope emits its own members. A CLASS whose methods are
    // declared `extern` emits TWO groups: every prototype (in declaration
    // order) and then every OUT-OF-BODY DEFINITION. slang keeps those
    // definition SubroutineSymbols out of every scope's member list
    // (Compilation::addOutOfBlockDecl), so members() alone finds NOTHING for
    // such a class — they are reachable only through
    // MethodPrototypeSymbol::getSubroutine(). Surelog lists the definitions
    // in DEFINITION-FILE order with the CONSTRUCTOR moved LAST (it binds
    // constructors in a second pass), which is why svunit_base reads
    // get_name(68), report(77), get_results(87), new(59).
    std::vector<const Symbol*> memberList;
    for (auto& member : body.members())
        memberList.push_back(&member);
    // The def-view package CLONE pass emits the second group ALONE.
    bool cloneMode = pkgClassTfClone != nullptr && classScope;
    std::vector<const Symbol*> items;
    if (!cloneMode)
        items = memberList;
    // § unitOobFuncOnDesign402 — the design listing of one $unit class's
    // out-of-body function: that definition alone.
    if (designScope && g_unitOobEmit402)
        items.assign(1, g_unitOobEmit402);
    // § dpiExportListedAtExportItem216 — the LISTING keys, recorded 1:1 with
    // `tfs` as it is filled and applied once the walk is over.  The walk
    // itself is NEVER reordered (creation order is load-bearing for binding).
    std::vector<size_t> tfItemKey216, tfExpKey216;
    bool anyDpiExport216 = false;
    const size_t infoBase216 = info ? info->taskFuncs.size() : 0;
    std::vector<const Symbol*> oobDefs;
    if (classScope) {
        for (auto& member : body.members()) {
            if (member.kind != SymbolKind::MethodPrototype)
                continue;
            auto& mp0 = member.as<MethodPrototypeSymbol>();
            if (mp0.flags.has(MethodFlags::Pure))
                continue;
            auto* impl0 = mp0.getSubroutine();
            // The definition's parentScope IS the class (slang re-parents it
            // there), so scope identity does not separate the two groups —
            // MEMBERSHIP does: an out-of-body definition is exactly the
            // subroutine members() never yields.
            if (!impl0 || !impl0->getSyntax())
                continue;
            if (std::find(memberList.begin(), memberList.end(),
                          (const Symbol*)impl0) != memberList.end())
                continue;
            oobDefs.push_back(impl0);
        }
        // § oobMacroDefAtExpansion402 (R11U402_OOBMACRO_OFF; cases
        // tests/probe/r11u402repro/cases/OM) — an out-of-body definition
        // written by a MACRO (UVM 1800.2-2017's uvm_packer
        // `M__UVM_GET_PACKED(byte)` ...) is ordered where the macro is
        // EXPANDED: Surelog compiles the preprocessed text, so the expansion
        // site is its place in definition-file order.  Comparing the raw
        // locations put every macro buffer after the file's own text (130
        // sv-tests UVM rows' first difference).
        const bool oobMacro402 = lawOn(402, "R11U402_OOBMACRO_OFF");
        auto oobKey402 = [&](const Symbol* x) {
            SourceLocation l = x->location;
            if (oobMacro402 && sm->isMacroLoc(l))
                l = sm->getFullyExpandedLoc(l);
            return l;
        };
        std::stable_sort(oobDefs.begin(), oobDefs.end(),
                         [&](const Symbol* a, const Symbol* b) {
                             bool ca = a->name == "new", cb = b->name == "new";
                             if (ca != cb)
                                 return cb;
                             if (ca && cb)
                                 return false;
                             if (oobMacro402) {
                                 auto ka = oobKey402(a), kb = oobKey402(b);
                                 if (ka != kb)
                                     return ka < kb;
                             }
                             return a->location < b->location;
                         });
        if (oobMacro402)
            for (auto* d402 : oobDefs)
                if (sm->isMacroLoc(d402->location))
                    lawTrace(402, "oobMacroDefAtExpansion402", std::string(d402->name));
        // § unitOobDefsNotInClass402 (R11U402_UNITOOB_OFF; cases
        // tests/probe/r11u402repro/cases/UO) — a class declared in $unit
        // lists NONE of its out-of-body definitions: Surelog compiles them in
        // the compilation unit, where a FUNCTION lands on the design's own
        // vpiTaskFunc as `cls::f` (not modelled here, a residue) and a TASK
        // or a CONSTRUCTOR is listed nowhere (golden UO/uo02, uo03).
        const bool unitOob402 =
            !cloneMode && body.asSymbol().getParentScope() &&
            body.asSymbol().getParentScope()->asSymbol().kind ==
                SymbolKind::CompilationUnit &&
            lawOn(402, "R11U402_UNITOOB_OFF");
        for (auto* d0 : oobDefs) {
            if (cloneMode && (d0->name == "new") != pkgClassTfCloneCtors)
                continue;
            if (unitOob402) {
                lawTrace(402, "unitOobDefsNotInClass402", std::string(d0->name));
                // § unitOobTaskOnDesign560 (r11u560, R11U560_UNITOOBTASK_OFF;
                // grid tools/probe/r11u560repro/cases/UO) -- Surelog v1.92
                // compiles every file-scope task_declaration
                // (CompileFileContent.cpp:66, :122-130, commit 36d9a5bcbe),
                // and an out-of-body `task cls::t` is one, so it joins the
                // functions on the design's vpiTaskFunc (golden r11u402repro
                // UO/uo03: `c::t`).  A constructor is still listed nowhere.
                if (d0->kind == SymbolKind::Subroutine &&
                    (d0->as<SubroutineSymbol>().subroutineKind == SubroutineKind::Function ||
                     lawOn(560, "R11U560_UNITOOBTASK_OFF")) &&
                    d0->name != "new")
                    g_unitOobFns402.emplace_back(&body.asSymbol(), d0);
                continue;
            }
            items.push_back(d0);
        }
    }
    // True for the second group: the definition's own listing fields differ
    // from an in-class method's (measured on ApbSlave's svunit classes).
    auto isOutOfBody = [&](const Symbol* sy) {
        return std::find(oobDefs.begin(), oobDefs.end(), sy) != oobDefs.end();
    };
    // § oobParamClassTypeParamFormalUnsupported31 — ...and because it is
    // compiled in the PACKAGE's scope, the class's own TYPE PARAMETERS are
    // not in scope there: a formal written as a bare `REQ` falls through
    // Surelog's CompileType catch-all to an `unsupported_typespec` NAMED AS
    // WRITTEN (the same catch-all the covergroup-handle and cover-cross arms
    // of TypeEmit already model), where we resolve it to the specialization's
    // actual type.  Returns the written parameter name, or empty.
    //
    // Measured on t41b, every cell BOTH directions, and the discriminator is
    // exactly out-of-body-ness — golden lists `uvm_sequencer::item_done`
    // TWICE in the elaborated uvm_pkg and gives the PROTOTYPE listing
    // `class_typespec 'uvm_sequence_item'` and the DEFINITION listing
    // `unsupported_typespec 'RSP'@uvm_pkg`, and we already agree on the first:
    //   e_mixed(input lit_t a, input REQ t) -> `lit_t` RESOLVED, `REQ` not
    //   in-body i_req(input REQ t)          -> RESOLVED  (not out-of-body)
    //   plainx31::e_plain (oob, class NOT parameterised) -> RESOLVED
    //   vparam31 #(int W) ... (input logic [W-1:0] a)    -> RESOLVED
    //     (a VALUE parameter is not a type parameter; the range folds)
    //   e_deflt(input REQ t = null) -> unsupported AND keeps its default
    //   pure virtual pv_cls(PT s) (in-class) -> RESOLVED
    // NOT modelled (measured, left): a typedef OF a type parameter
    // (`typedef REQ this_r_t;` used as a formal) is unsupported only in the
    // IMPORT COPIES of the definition and resolved in the declaring package's
    // own listing — an asymmetry no single predicate here can express; and
    // `uvm_resource_types::rsrc_q_t`, a SCOPED name into another class (21
    // rows), which is a different catch-all.
    auto oobClassTypeParamName31 =
        [&](const syntax::DataTypeSyntax* tsyn) -> std::string_view {
        if (!classScope || !tsyn ||
            tsyn->kind != syntax::SyntaxKind::NamedType)
            return {};
        auto& nt31 = tsyn->as<syntax::NamedTypeSyntax>();
        if (nt31.name->kind != syntax::SyntaxKind::IdentifierName)
            return {};
        auto id31 =
            nt31.name->as<syntax::IdentifierNameSyntax>().identifier.valueText();
        if (id31.empty())
            return {};
        const Symbol* f31 = body.find(id31);
        if (f31 && f31->kind == SymbolKind::TypeParameter)
            return id31;
        return {};
    };
    // § oobUnitClsTdUnsupported410 (R11U410_OOBUNITCLSTD_OFF; cases
    // tools/probe/r11u410repro/cases/OT; sv-tests
    // generic/member/class_member_test_18.sv, _19) — the same placeholder
    // for a TYPEDEF the class body declares, when the class's home is
    // `$unit` (its out-of-body FUNCTION listed on the design by
    // § unitOobFuncOnDesign402): the definition is compiled in `$unit`, where
    // the class typedef is not in scope, and ElaborationStep's repair map
    // (typedefs of struct, enum and union kinds) never names a scalar,
    // vector, atom or string typedef, so `bool x` stays an
    // unsupported_typespec named as written (golden OT ot01, ot06; a struct
    // or enum typedef resolves, ot05; a package or module home resolves,
    // ot02, ot03).
    auto unitClsTdName410 = [&](const syntax::DataTypeSyntax* tsyn,
                                const Symbol& sub) -> std::string_view {
        if (!tsyn || tsyn->kind != syntax::SyntaxKind::NamedType)
            return {};
        auto& nt = tsyn->as<syntax::NamedTypeSyntax>();
        if (nt.name->kind != syntax::SyntaxKind::IdentifierName)
            return {};
        auto id = nt.name->as<syntax::IdentifierNameSyntax>().identifier.valueText();
        auto* cs = sub.getParentScope();
        if (id.empty() || !cs || cs->asSymbol().kind != SymbolKind::ClassType ||
            !cs->asSymbol().getParentScope() ||
            cs->asSymbol().getParentScope()->asSymbol().kind != SymbolKind::CompilationUnit)
            return {};
        const Symbol* f = cs->find(id);
        if (!f || f->kind != SymbolKind::TypeAlias || f->getParentScope() != cs)
            return {};
        switch (f->as<TypeAliasType>().targetType.getType().getCanonicalType().kind) {
            case SymbolKind::EnumType:
            case SymbolKind::PackedStructType:
            case SymbolKind::UnpackedStructType:
            case SymbolKind::PackedUnionType:
            case SymbolKind::UnpackedUnionType:
            case SymbolKind::ClassType:
                return {};
            default:
                break;
        }
        if (!lawOn(410, "R11U410_OOBUNITCLSTD_OFF"))
            return {};
        lawTrace(410, "oobUnitClsTdUnsupported410", std::string(id));
        return id;
    };
    // § oobClassTypeParamLocalUnsupported105 — THE BODY-LOCAL HALF OF
    // § oobParamClassTypeParamFormalUnsupported31, decoded from Surelog and
    // measured on golden in both views.
    //
    // > A subroutine DEFINED OUT OF BODY is compiled with the enclosing
    // > PACKAGE (or `$unit`, or the module) as the component
    // > (`CompilePackage.cpp:213` hands `m_package` to `compileFunction`;
    // > `CompileStmt.cpp:2692`'s `paClass_scope` arm only RENAMES the function
    // > `cls::meth` and never switches the scope).  The class's own type
    // > parameters are therefore not on that component's lexical chain, so a
    // > BODY LOCAL written as a bare `REQ` falls through
    // > `CompileHelper::compileDatastructureTypespec`'s catch-all
    // > (`CompileType.cpp:1053`) to an `unsupported_typespec` carrying the
    // > WRITTEN name, stamped with the component's instance
    // > (`CompileType.cpp:2135-2136`) — the DECLARING PACKAGE, and NOTHING when
    // > the class's home is `$unit` or a module.  `ElaborationStep::
    // > bindTypedefs_` repairs such a placeholder ONLY from its design-wide
    // > `specs` map (`ElaborationStep.cpp:328-357`), which is filled from
    // > TYPEDEFS ALONE — a type PARAMETER is never in it, so the placeholder is
    // > PERMANENT.
    //
    // The predicate is § 31's, unchanged and SHARED (`oobClassTypeParamName31`
    // below), plus ONE guard this arm measured and § 31 never had to:
    //
    //   g105_a3 `s105` — a package that ALSO declares a TYPEDEF of the same
    //   simple name as the class's type parameter.  Golden RESOLVES the
    //   out-of-body local to THAT TYPEDEF (`int_typespec 'T105COLLIDE'`), not
    //   to a placeholder and not to the parameter's default — because the
    //   package's own type table answers first.  So a name the class's HOME
    //   SCOPE CHAIN can answer with a typedef is NOT this law's.
    //
    // The whole grid, read off golden (LHS) in both views, `def` and `elab`:
    //   OUT-OF-BODY body local, the class's OWN parameter  (a1 `xo_t`)
    //                                          -> unsupported 'T'  @p105
    //   ...defaulted from another parameter    (a1 `xo_u`, `type U = T`)
    //                                          -> unsupported 'U'  @p105
    //   ...defaulted to an INT                 (a1 `xo_w`, `type W = int`)
    //                                          -> unsupported 'W'  @p105
    //     (the DEFAULT's kind is irrelevant — we emitted `int_typespec` there)
    //   ...in a task / a static method / a void method / a method with a
    //      RETURN type (a1 `to_t`, `so_t`, `zo_t`, `yo_t`)  -> all unsupported
    //   ...WITH AN INITIALISER (a3 `xo_init`)   -> unsupported 'XT' @x105
    //   ...two methods of one class (a3 `wo_1`/`wo_2`) -> ONE OBJECT EACH
    //   ...an INHERITED parameter, out-of-body (a2 `do_t`) -> unsupported @q105
    //   ...the class's home is `$unit` (a2 `uo_t`) or a MODULE (a2 `mo_t`)
    //                                          -> unsupported, NO vpiInstance
    //   ...the SPECIALISED copy in a module (a1 TOPMOD) / an IMPORTER package's
    //      copy (the corpus: MiniAmiq's `svaunit_pkg`) -> unsupported, and the
    //      instance stays the DECLARING package
    //   IN-BODY body local, same parameter (a1 `lo_t`, a2 `ib_u`)
    //                                          -> RESOLVED (`class_typespec`)
    //   OUT-OF-BODY local typed by a TYPEDEF OF the parameter (a1 `xo_td`)
    //                                          -> RESOLVED, named `my_t`
    //   OUT-OF-BODY local of a plain class / a plain typedef / an int
    //      (a1 `xo_cls`, `xo_pln`, a2 `po_c`, `po_i`)      -> RESOLVED
    //   OUT-OF-BODY local whose RANGE names a VALUE parameter (a2 `vo_v`)
    //                                          -> RESOLVED (`logic_typespec`)
    //   OUT-OF-BODY local shadowed by a package typedef (a3 `so_c`)
    //                                          -> RESOLVED to the TYPEDEF
    //
    // MEASURED AND DELIBERATELY NOT MODELLED (each a residue of this pass, all
    // with ZERO corpus reach — the fence over both pristine corpora found no
    // site):
    //   * the ARRAY spellings (a3 `uo_fix`/`uo_q`/`uo_dyn`): golden puts the
    //     placeholder on the ELEMENT `ref_var`, a different emission site;
    //   * the SCOPED spelling `c::T` as a local (a3 `vo_scoped`) or as an
    //     out-of-body RETURN type (a1 `oob_ret`, which is the only spelling
    //     slang accepts there): golden degrades those too, named with the
    //     written text;
    //   * an out-of-body NESTED-BLOCK local (`begin REQ l_oob2; ... end`,
    //     r10uvm87repro/v87_a3_oob.sv): golden degrades it exactly like a
    //     top-level body local, but our block-item declarations are emitted at
    //     a different site, which this branch does not reach.
    //
    // The guard walks the class's own SCOPE CHAIN and then every PACKAGE and
    // COMPILATION UNIT the compilation holds, because Surelog's `specs` map is
    // DESIGN-WIDE and keyed by the BARE name: arm a3's `t105` puts the
    // colliding typedef in a package `t105` does NOT import, and golden STILL
    // repairs the placeholder from it (`int_typespec 't105other::T105FAR'`).
    // The walk runs ONLY when the law is about to fire — an out-of-body local
    // written as a type parameter, six sites in the whole UVM tree — so it
    // never becomes a per-declaration cost.
    auto oobTpLocalShadowedByTd105 = [&](std::string_view id105) -> bool {
        auto isTd105 = [&](const Scope* sc105) {
            if (!sc105)
                return false;
            const Symbol* f105 = sc105->find(id105);
            return f105 != nullptr && f105->kind == SymbolKind::TypeAlias;
        };
        for (auto sc105 = body.asSymbol().getParentScope(); sc105;
             sc105 = sc105->asSymbol().getParentScope())
            if (isTd105(sc105))
                return true;
        for (auto* pk105 : comp.getPackages())
            if (isTd105(pk105))
                return true;
        for (auto* cu105 : comp.getCompilationUnits())
            if (isTd105(cu105))
                return true;
        return false;
    };
    // § baseClassTypeParamFormalUnsupported34 — the SAME catch-all,
    // one scope over.
    //
    // > A formal written as a TYPE PARAMETER the class does not itself
    // > declare — one it only INHERITS from a parameterised base — falls
    // > through Surelog's CompileType to an `unsupported_typespec` NAMED AS
    // > WRITTEN, with NO vpiInstance and its own object per declaration.
    //
    // § oobParamClassTypeParamFormalUnsupported31 found the same degradation
    // for an OUT-OF-BODY definition (compiled in the package's scope, where
    // the class's own parameters are not visible); this is an IN-BODY formal
    // whose name is simply not in the derived class's data-type table.
    // t46a pins the predicate on the SPELLING, not on the resolved type:
    // `deri46 extends basei46 #(int)` writing `di_node(IP46 n)` gets
    // `unsupported_typespec 'IP46'` where the identical `di_ctl(int n)` gets
    // `int_typespec ''`, and a name INHERITED as an ordinary typedef
    // (`ns46use46::e_scq(nsq46_t q)`) resolves normally — it is
    // type-parameter-ness plus not-declared-here.  Reach: 12 rows, three on
    // every UVM-4 test — `uvm_component_proxy::get_immediate_children`'s two
    // `STRUCTURE` formals and `uvm_component_name_check_visitor::visit`'s
    // `NODE`, both parameters of `uvm_structure_proxy` / `uvm_visitor`.
    auto baseTypeParamName34 =
        [&](const syntax::DataTypeSyntax* tsyn) -> std::string_view {
        if (!classScope || !tsyn ||
            tsyn->kind != syntax::SyntaxKind::NamedType)
            return {};
        auto& nt34 = tsyn->as<syntax::NamedTypeSyntax>();
        if (nt34.name->kind != syntax::SyntaxKind::IdentifierName)
            return {};
        auto id34 =
            nt34.name->as<syntax::IdentifierNameSyntax>().identifier.valueText();
        if (id34.empty())
            return {};
        // slang re-publishes every inherited member into the derived class's
        // own scope as a TRANSPARENT wrapper, so `find` alone cannot tell
        // "declared here" from "inherited" — the wrapper IS the distinction.
        // slang's derived-class scope answers `find` with the BASE's own
        // parameter symbol, so the discriminator is not whether the name
        // resolves but WHERE it was declared.
        const Symbol* f34 = body.find(id34);
        if (!f34 || f34->kind != SymbolKind::TypeParameter ||
            f34->getParentScope() == &body)
            return {};
        return id34;
    };
    // § classScopedTdFormalUnsupported34 — the catch-all's THIRD spelling.
    //
    // > A formal written as a typedef reached through a CLASS SCOPE
    // > (`uvm_resource_types::rsrc_q_t`) keeps its written text and degrades
    // > to an `unsupported_typespec` — exactly when that typedef's WRITTEN
    // > TARGET is itself a NAME.  A typedef of a type declared IN PLACE
    // > resolves, named by its own simple name, array dimensions included.
    //
    // t46a reads twelve cells off ONE golden, all in one class, and the
    // FIRST reading of them was wrong: "class / struct / container degrade"
    // fitted every synthetic cell and then inverted a real UVM row
    // (`uvm_resource_base::init_access_record`, whose
    // `uvm_resource_types::access_t` is an unpacked STRUCT that golden
    // resolves).  The written target is the discriminator:
    //   `typedef el46 nsq46_t;`            -> unsupported 'ns46::nsq46_t'
    //   `typedef st46_t nss46_t;`          -> unsupported 'nsx46::nss46_t'
    //   `typedef el46 nsc46_t[string];`    -> unsupported 'nsx46::nsc46_t'
    //   `typedef el46 nsl46_t[$];`         -> unsupported 'nsx46::nsl46_t'
    //   `typedef int nsi46_t;`             -> int_typespec    'nsi46_t'
    //   `typedef enum int {…} nse46_t;`    -> enum_typespec   'nse46_t'
    //   `typedef logic [7:0] nsv46_t;`     -> logic_typespec  'nsv46_t'
    //   `typedef string nst46_t;`          -> string_typespec 'nst46_t'
    //   `typedef struct packed {…} nsp46_t;` -> struct_typespec 'nsp46_t'
    //   `typedef struct {…} nsu46_t;`      -> struct_typespec 'nsu46_t'
    //   `typedef int nsm46_t[string];`     -> array_typespec  'nsm46_t'
    //   `typedef int nsn46_t[4];`          -> array_typespec  'nsn46_t'
    // and the PACKAGE-scoped control says the `::` alone is not the trigger:
    // `q46use::qc_pkg(p46::acls46_t)` binds the ordinary shared listing
    // object.  Each degraded formal gets its OWN object (`q46use::qb_scq`
    // does not share `use46::b_scq`'s).  Reach: 21 rows,
    // `uvm_resource_types::rsrc_q_t` (`typedef uvm_queue#(uvm_resource_base)
    // rsrc_q_t;`) on all four UVM-4 tests.
    auto classScopedUnsupName34 =
        [&](const syntax::DataTypeSyntax* tsyn) -> std::string {
        if (!tsyn || tsyn->kind != syntax::SyntaxKind::NamedType)
            return {};
        auto& nt34 = tsyn->as<syntax::NamedTypeSyntax>();
        if (nt34.name->kind != syntax::SyntaxKind::ScopedName)
            return {};
        // The chain of simple identifiers, left to right.
        std::vector<std::string_view> segs34;
        std::function<bool(const syntax::NameSyntax*)> walk34 =
            [&](const syntax::NameSyntax* n34) -> bool {
            if (!n34)
                return false;
            if (n34->kind == syntax::SyntaxKind::ScopedName) {
                auto& sn34 = n34->as<syntax::ScopedNameSyntax>();
                return walk34(sn34.left) && walk34(sn34.right);
            }
            if (n34->kind == syntax::SyntaxKind::IdentifierName) {
                segs34.push_back(n34->as<syntax::IdentifierNameSyntax>()
                                     .identifier.valueText());
                return true;
            }
            return false;
        };
        if (!walk34(nt34.name) || segs34.size() < 2)
            return {};
        // The ROOT must be a CLASS in scope — a package root is the control
        // that resolves.
        const Symbol* root34 = nullptr;
        for (const Scope* sc34 = &body; sc34 && !root34;
             sc34 = sc34->asSymbol().getParentScope())
            root34 = sc34->find(segs34.front());
        if (!root34)
            return {};
        const Scope* cur34 = nullptr;
        if (root34->kind == SymbolKind::ClassType)
            cur34 = &root34->as<ClassType>();
        else if (root34->kind == SymbolKind::GenericClassDef)
            if (auto* ds34 = root34->as<GenericClassDefSymbol>()
                                 .getDefaultSpecialization(body);
                ds34 && ds34->kind == SymbolKind::ClassType)
                cur34 = &ds34->as<ClassType>();
        if (!cur34)
            return {};
        const Symbol* leaf34 = nullptr;
        for (size_t i34 = 1; i34 < segs34.size(); i34++) {
            leaf34 = cur34->find(segs34[i34]);
            if (!leaf34)
                return {};
            if (i34 + 1 < segs34.size()) {
                if (leaf34->kind != SymbolKind::ClassType)
                    return {};
                cur34 = &leaf34->as<ClassType>();
            }
        }
        if (!leaf34 || leaf34->kind != SymbolKind::TypeAlias)
            return {};
        // The predicate is on the typedef's WRITTEN TARGET, not on the
        // resolved type: a class-scope typedef of ANOTHER NAME cannot be
        // re-resolved from outside the class, while one whose target is
        // declared IN PLACE can.  Array dimensions on the declarator make no
        // difference either way — `typedef int nsm46_t[string]` resolves and
        // `typedef el46 nsc46_t[string]` does not.
        auto* tdsyn34 = leaf34->as<TypeAliasType>().getSyntax();
        if (!tdsyn34 ||
            tdsyn34->kind != syntax::SyntaxKind::TypedefDeclaration)
            return {};
        const syntax::DataTypeSyntax* tdt34 =
            tdsyn34->as<syntax::TypedefDeclarationSyntax>().type;
        if (!tdt34 || tdt34->kind != syntax::SyntaxKind::NamedType)
            return {};
        std::string out34;
        for (auto& sg34 : segs34) {
            if (!out34.empty())
                out34 += "::";
            out34 += std::string(sg34);
        }
        return out34;
    };
    // § tdListingFormalAsWritten33 — the package TYPEDEF a formal is WRITTEN
    // as, recovered from the syntax rather than from the resolved type.
    //
    // Surelog compiles the written name against the scope's data-type table,
    // so a formal keeps the TYPEDEF it names; we resolve the slang Type, which
    // canonicalises two spellings away and loses the listing object with them:
    //
    //   (a) a formal written as one of the class's own TYPE PARAMETERS whose
    //       argument (here always the DEFAULT) is a package typedef —
    //       `uvm_tlm_if #(type P=uvm_tlm_phase_e)::nb_transport_fw(…, ref P p,
    //       …)`.  t44a pins it: golden's `f_pe(PE p)` binds the very SAME
    //       object as the directly-written control `g_pe(e44_t p)` — a type
    //       parameter is emitted exactly as if its argument had been written.
    //   (b) a formal written as a package CLASS-ALIAS typedef
    //       (`typedef uvm_time uvm_tlm_time;` used as `b_transport(…,
    //       uvm_tlm_time delay)`), where we name the CLASS (`uvm_time`).
    //
    // The lookup walks OUT of the class scope on purpose: `h_alias(alias44_t
    // d)` in a class writes a name its enclosing PACKAGE declares.
    auto writtenPkgTdAlias33 =
        [&](const syntax::DataTypeSyntax* tsyn,
            bool& viaTypeParam) -> const TypeAliasType* {
        viaTypeParam = false;
        if (!tsyn || tsyn->kind != syntax::SyntaxKind::NamedType)
            return nullptr;
        auto& nt33 = tsyn->as<syntax::NamedTypeSyntax>();
        if (nt33.name->kind != syntax::SyntaxKind::IdentifierName)
            return nullptr;
        auto id33 =
            nt33.name->as<syntax::IdentifierNameSyntax>().identifier.valueText();
        if (id33.empty())
            return nullptr;
        const Symbol* f33 = nullptr;
        for (const Scope* sc33 = &body; sc33 && !f33;
             sc33 = sc33->asSymbol().getParentScope())
            f33 = sc33->find(id33);
        if (!f33)
            return nullptr;
        const Type* t33 = nullptr;
        if (f33->kind == SymbolKind::TypeParameter) {
            viaTypeParam = true;
            t33 = &f33->as<TypeParameterSymbol>().targetType.getType();
        }
        else if (f33->kind == SymbolKind::TypeAlias)
            t33 = &f33->as<TypeAliasType>();
        return t33 ? pkgHomedTdAlias18(*t33) : nullptr;
    };
    // § tdListingFormalAsWritten33 / § pkgContainerTdFormalListing34 —
    // bind a formal to the PACKAGE TYPEDEF LISTING object its written name
    // selects, or return null.  Named (rather than inlined in the io_decl
    // if-chain) because the § pureVirtIoDecls30 PURE VIRTUAL prototype arm
    // needs the same law: `uvm_port_component_base::get_connected_to(ref
    // uvm_port_list list)` is a pure virtual, and it is 4 of the family's
    // 20 rows.
    auto writtenPkgTdListingTs34 =
        [&](const syntax::DataTypeSyntax* argTsyn,
            UHDM::ref_typespec* rt) -> UHDM::typespec* {
        bool viaTp33 = false;
        auto* al33 = writtenPkgTdAlias33(argTsyn, viaTp33);
        if (!al33)
            return nullptr;
        // Decide from the SLANG type, not from the UHDM object: a package
        // CLASS-ALIAS typedef has NO def listing at all (t44a:
        // `p44::alias44_t` is listed by `ELABPKG:p44` only), so in the def
        // pass there is nothing yet to inspect — and that is exactly the case
        // that must still be deferred.
        auto& ct33 = al33->targetType.getType().getCanonicalType();
        // (c) § pkgContainerTdFormalListing34 — a package typedef whose
        // target is a CONTAINER of a class (`typedef uvm_port_component_base
        // uvm_port_list[string];` used as `get_connected_to(ref uvm_port_list
        // list)`) binds the same package listing object a class ALIAS does;
        // we resolve through the alias and name the ELEMENT class instead.
        // t46a reads all four container kinds off one golden — associative,
        // queue, dynamic and fixed unpacked, each `class_typespec
        // \'p46::a*46_t\'@q46`, the very object the directly-scoped spelling
        // (`q46use::qd_pkg(ref p46::amap46_t)`) binds too.  A container over
        // a STRUCT or an INT is a DIFFERENT object kind in golden
        // (`array_typespec`) and is deliberately left.  Reach: 20 rows,
        // `uvm_pkg::uvm_port_list` on all four UVM-4 tests.
        auto contOfClass34 = [&]() {
            const Type* e34 = &ct33;
            bool cont34 = false;
            for (;;) {
                auto& c34 = e34->getCanonicalType();
                if (c34.kind != SymbolKind::AssociativeArrayType &&
                    c34.kind != SymbolKind::QueueType &&
                    c34.kind != SymbolKind::DynamicArrayType &&
                    c34.kind != SymbolKind::FixedSizeUnpackedArrayType)
                    break;
                const Type* n34 = c34.getArrayElementType();
                if (!n34)
                    return false;
                e34 = n34;
                cont34 = true;
            }
            return cont34 && e34->getCanonicalType().isClass();
        };
        if (ct33.isClass()) {
            // (a) and (b): a class ALIAS is the one spelling the
            // shared-typespec path resolves through.
        }
        else if (contOfClass34()) {
            // (c)
        }
        else if (viaTp33 && (ct33.kind == SymbolKind::EnumType ||
                             ct33.kind == SymbolKind::PackedStructType ||
                             ct33.kind == SymbolKind::UnpackedStructType ||
                             ct33.kind == SymbolKind::PackedUnionType ||
                             ct33.kind == SymbolKind::UnpackedUnionType)) {
            // (a) only: a DIRECTLY written aggregate already binds this
            // object through the shared path.
        }
        else
            return nullptr;
        UHDM::typespec* cand33 = nullptr;
        if (auto t33 = pkgTopTypedefTs.find((const void*)al33);
            t33 != pkgTopTypedefTs.end())
            cand33 = t33->second;
        if (!pkgTopEmit)
            pkgForeignTsTopFixups.emplace_back(rt, al33);
        if (!cand33 && !pkgTopEmit)
            if (auto d33 = typedefTs.find((const Type*)al33);
                d33 != typedefTs.end())
                cand33 = d33->second;
        return cand33;  // null: the deferred re-point still runs
    };
    // § classTypeParamTdGroupLastWins33c — the class-scope TYPE-PARAMETER
    // typespec GROUP.
    //
    // > A class holds ONE typespec per DISTINCT RESOLVED TYPE among its own
    // > TYPE PARAMETERS.  Every formal written as one of those parameters, or
    // > as a typedef of one of them, binds that single object, and its NAME is
    // > the typedef of the LAST such parameter IN PARAMETER-DECLARATION ORDER
    // > that has one.  A typedef that is NOT of a type parameter, and a formal
    // > written as the bare builtin, each keep their own object.
    //
    // t41b §(c) saw the shape on one cell and read the winner as "the last
    // typedef declared"; `t45a` refutes that and replaces it.  `ord45
    // #(type A=int, B=A, C=A)` declares `typedef C c_t; typedef A a_t;
    // typedef B b_t;` — LAST TYPEDEF is `b_t`, and golden names all six
    // formals `c_t`, the typedef of the LAST PARAMETER.  Every other cell
    // agrees, and UVM's `uvm_master_imp #(REQ=int, RSP=int, IMP=int,
    // REQ_IMP=IMP, RSP_IMP=IMP)` is the same reading: `REQ`/`RSP` have no
    // typedef and do not re-stamp, so the winner is `RSP_IMP`'s
    // `this_rsp_type` — which is exactly what golden writes on all four
    // UVM-4 tests.
    //
    // The rest of `t45a`, all read off one golden, both directions:
    //   * `one45 #(type A=int)`, a group of ONE: `g_par(A x)` binds the SAME
    //     object as `g_td(a1_t x)` and is named `a1_t` — the parameter
    //     spelling is bound even when the group has a single member.
    //   * `g_raw(int x)` and `mix45::h_raw(int x)` are NOT in the group
    //     (`int_typespec ''`, their own objects), and `mix45`'s
    //     `typedef int m_plain_t` — declared BETWEEN two parameter typedefs —
    //     keeps its own object and its own name.  Membership is
    //     type-parameter-ness, not the resolved type.
    //   * `kind45`: a `shortint` group of two (`t_t` wins) and a CLASS group
    //     of two (`v_t` wins) — the law is not about `int`.
    //   * `two45 #(type A=int, B=integer, C=A)`: `x_t`/`z_t` share one
    //     `int_typespec` named `z_t` while `y_t` keeps its own
    //     `integer_typespec` — the group key is the RESOLVED type.
    //   * `spec45`: the group re-forms per SPECIALIZATION.
    //
    // A parameter whose type is a package TYPEDEF is deliberately OUT: t41b's
    // `seqx31 #(type REQ = ven_t); typedef REQ this_r_t;` makes golden rename
    // the PACKAGE's shared `ven_t` listing object to `p31v::this_r_t` for the
    // whole compile (`p31a::a_ven` reads it too) — a whole-corpus re-point
    // with a different blast radius, and § tdListingFormalAsWritten33 already
    // owns that spelling.  Nothing here may touch a package listing object.
    std::map<const Type*, const TypeAliasType*> tpGroupWinner33c;
    std::map<const Symbol*, const Type*> tpGroupKeyOf33c;
    if (classScope) {
        // Which class typedef NAMES which type parameter — read off the
        // written syntax, because the slang type has already canonicalised
        // `typedef A a_t;` and `typedef int a_t;` to the same thing.
        std::map<const Symbol*, const TypeAliasType*> tdOfTp33c;
        for (auto& mem33c : body.members()) {
            if (mem33c.kind != SymbolKind::TypeAlias)
                continue;
            auto& al33c = mem33c.as<TypeAliasType>();
            auto* syn33c = al33c.getSyntax();
            if (!syn33c ||
                syn33c->kind != syntax::SyntaxKind::TypedefDeclaration)
                continue;
            const syntax::DataTypeSyntax* dt33c =
                syn33c->as<syntax::TypedefDeclarationSyntax>().type;
            if (!dt33c || dt33c->kind != syntax::SyntaxKind::NamedType)
                continue;
            auto& nt33c = dt33c->as<syntax::NamedTypeSyntax>();
            if (nt33c.name->kind != syntax::SyntaxKind::IdentifierName)
                continue;
            auto id33c = nt33c.name->as<syntax::IdentifierNameSyntax>()
                             .identifier.valueText();
            if (id33c.empty())
                continue;
            if (const Symbol* f33c = body.find(id33c);
                f33c && f33c->kind == SymbolKind::TypeParameter)
                tdOfTp33c[f33c] = &al33c;
        }
        // ...then walk the parameters IN DECLARATION ORDER so the last one
        // with a typedef owns the group's name.
        for (auto& mem33c : body.members()) {
            if (mem33c.kind != SymbolKind::TypeParameter)
                continue;
            auto& pty33c =
                mem33c.as<TypeParameterSymbol>().targetType.getType();
            // `type B = A` hands back A's own type-parameter alias, so the
            // group key has to be the CANONICAL type — that is what makes
            // `#(type A=int, B=A, C=A)` one group of three.
            if (pkgHomedTdAlias18(pty33c))
                continue;  // a package typedef — not this law (see above)
            auto& cty33c = pty33c.getCanonicalType();
            // Aggregates are the SHARED package-listing kinds that
            // § pkgImportAggCloneLastWriter32 and
            // § tdListingFormalAsWritten33 own; t45a has no aggregate cell and
            // this law must not reach into that graph.
            if (cty33c.kind == SymbolKind::EnumType ||
                cty33c.kind == SymbolKind::PackedStructType ||
                cty33c.kind == SymbolKind::UnpackedStructType ||
                cty33c.kind == SymbolKind::PackedUnionType ||
                cty33c.kind == SymbolKind::UnpackedUnionType)
                continue;
            const Type* key33c = &cty33c;
            // ONLY a parameter that HAS a typedef is in the group.  UVM is the
            // cell that pins this: `uvm_master_imp #(REQ=int, RSP=int, IMP=int,
            // REQ_IMP=IMP, RSP_IMP=IMP)` gives `get(output REQ t)` its own
            // ANONYMOUS `int_typespec` in golden while `new`'s three
            // typedef-aliased parameters share the named one.  Binding every
            // same-typed parameter measured +24 rows on BuildUVMPkg alone.
            auto t33c = tdOfTp33c.find(&mem33c);
            if (t33c == tdOfTp33c.end())
                continue;
            tpGroupKeyOf33c[&mem33c] = key33c;
            tpGroupWinner33c[key33c] = t33c->second;
            tpGroupKeyOf33c[t33c->second] = key33c;
        }
    }
    // The ONE object per group, for the duration of THIS listing.
    std::map<const Type*, UHDM::typespec*> tpGroupTs33c;
    auto tpGroupKey33c =
        [&](const syntax::DataTypeSyntax* tsyn) -> const Type* {
        if (tpGroupWinner33c.empty() || !tsyn ||
            tsyn->kind != syntax::SyntaxKind::NamedType)
            return nullptr;
        auto& nt33c = tsyn->as<syntax::NamedTypeSyntax>();
        if (nt33c.name->kind != syntax::SyntaxKind::IdentifierName)
            return nullptr;
        auto id33c =
            nt33c.name->as<syntax::IdentifierNameSyntax>().identifier.valueText();
        if (id33c.empty())
            return nullptr;
        const Symbol* f33c = body.find(id33c);
        if (!f33c)
            return nullptr;
        auto k33c = tpGroupKeyOf33c.find(f33c);
        if (k33c == tpGroupKeyOf33c.end() ||
            !tpGroupWinner33c.count(k33c->second))
            return nullptr;
        return k33c->second;
    };
    // An out-of-body definition is compiled in the HOME PACKAGE's scope, not
    // the class header's: its own object, and every typespec its return type,
    // formals and body locals mint, carry vpiInstance = that package. An
    // in-class method (and every prototype) carries none.
    UHDM::instance* oobHomePkg = nullptr;
    if (classScope && !oobDefs.empty()) {
        UHDM::BaseClass* hp0 = cloneMode ? (UHDM::BaseClass*)pkgClassTfClone
                                         : ((UHDM::class_defn*)m)->VpiParent();
        if (hp0 && hp0->UhdmType() == UHDM::uhdmpackage)
            oobHomePkg = (UHDM::instance*)hp0;
    }
    // ...and the § oobParamClassTypeParamFormalUnsupported31 typespec takes
    // the package the class is DECLARED in even in a package CLONE pass,
    // where `oobHomePkg` deliberately names the clone target: golden reads
    // `DEFPKG adpcm_pkg::::uvm_sequencer::put` as `unsupported_typespec
    // 'REQ'@uvm_pkg`, and t41b reads the same shape as `@p31v` in both
    // importers' copies.  20 of the law's 210 rows are these copies.
    UHDM::instance* oobDeclPkg31 = nullptr;
    if (classScope && !oobDefs.empty())
        if (auto* hp31 = ((UHDM::class_defn*)m)->VpiParent();
            hp31 && hp31->UhdmType() == UHDM::uhdmpackage) {
            oobDeclPkg31 = (UHDM::instance*)hp31;
            // § oobClassTypeParamPlaceholderPerView213 — THE HOME PACKAGE'S
            // OWN **DEF** LISTING OF AN OUT-OF-BODY CLASS METHOD STAMPS ITS
            // TYPE-PARAMETER PLACEHOLDER WITH THE **DEF** PACKAGE.
            //
            // THE SURELOG DECODE, in one line each.
            //   * `FunctorCompilePackage::operator()` (CompilePackage.cpp
            //     :60-72) compiles a package TWICE: the elaborated `Package`
            //     with `Reduce::Yes`, then `m_package->getUnElabPackage()`
            //     with `Reduce::No`.  They are two DesignComponents.
            //   * A `function void C::m(); ... endfunction` written at package
            //     level is a package-level `paFunction_declaration`
            //     (CompilePackage.cpp:213-218), so BOTH compiles walk the same
            //     out-of-body body, each against ITS OWN component.
            //   * `CompileHelper::compileTypespec`'s catch-all closes with
            //     `result->Instance(component->getUhdmInstance())`
            //     (CompileType.cpp:2135-2136) — so the placeholder minted in
            //     the `Reduce::No` compile carries the UNELABORATED package's
            //     UHDM object...
            //   * ...and that object IS the `AllPackages` entry:
            //     `UhdmWriter` fills `d->AllPackages()` from
            //     `pack->getUnElabPackage()->getUhdmInstance()`
            //     (UhdmWriter.cpp:4959-4966) while `TopPackages` holds the
            //     elaborated twin.  Per-view compile, per-view instance.
            //
            // WHY WE GOT IT WRONG.  Our package classes ride the ELABORATED
            // view only (§ emitPackageClasses), so the DEF listing is built by
            // `emitPackageClassMethodClones` re-running `emitTaskFuncs` over
            // the class_defn — whose `VpiParent` is the TOP package, whatever
            // listing is being written.  `hp31` above therefore named the
            // elaborated twin in BOTH views, and `typespec::Compare` READS
            // `Instance` (generated typespec.cpp:94), so the judge followed
            // our def-view placeholder into the ELABORATED package and scored
            // golden's DEF `Param_assigns` against our elaborated ones — the
            // SeqDriver x2 fifty-line head, whose printed pair was a
            // `param_assign` Rhs that is identical on both sides (r10uvm210
            // measured that cell EQUAL in all four package listings).
            //
            // THE WINDOW, and why each conjunct is here.  `pkgClassTfClone`
            // is non-null in exactly two drivers: `emitPackageClassMethodClones`
            // (the HOME package's own DEF listing, `pkgImportCloneEmit` false)
            // and `emitImportedPkgClassMethodClones` (an IMPORTER's clone,
            // which sets `pkgImportCloneEmit`).  Only the first is this law's:
            // golden's import clones keep the ELABORATED home package in BOTH
            // importer views, measured on arm C and on the corpus (every
            // `package[*:adpcm_pkg]` copy reads `TOPPKG:uvm_pkg` on both
            // sides, pristine).  The identity test `!= hp31` keeps the stamp a
            // no-op on the elaborated listing, and the NAME test refuses any
            // future driver that points `pkgClassTfClone` at a package that is
            // not this class's own home.
            if (pkgClassTfClone && !pkgImportCloneEmit &&
                (UHDM::BaseClass*)pkgClassTfClone != hp31 &&
                pkgClassTfClone->VpiName() == hp31->VpiName())
                oobDeclPkg31 = (UHDM::instance*)pkgClassTfClone;
        }
    // § pureVirtIoRanges34 — a formal's io_decl RANGES: the unpacked, the
    // DYNAMIC-array, the QUEUE and the § assocIoRange9 associative arms, in
    // one place because a PURE VIRTUAL prototype carries exactly the same
    // ones.  § pureVirtIoDecls30 gave the prototype its io_decls but never
    // their Ranges, and t46a reads every cell off one golden: golden gives
    // `pure virtual function void p_str(output string q[$])` the same
    // `[0:$]` its DEFINED control `n_str` gets, and the same for a fixed
    // unpacked dim, a dynamic dim, an associative dim and `[$][$]`.  Reach:
    // 16 rows, 4 on every UVM-4 test — `uvm_report_server::get_id_set` /
    // `get_severity_set`, `uvm_reg_transaction_order_policy::order` and
    // `uvm_structure_proxy::get_immediate_children`, every one of them a
    // `pure virtual` with a queue formal.
    // `hoist135` — § assocIdxNameHoistNet135.  An io_decl range NEVER takes the
    // promoted associative form, so a NAME-spelled index here always carries a
    // visible `ref_obj`; it enters the hoist pool only from the OUT-OF-BODY
    // DEFINITION's own listing.  The `extern` PROTOTYPE listing runs this same
    // lambda over the SAME formal symbols and must NOT push: golden leaves the
    // prototype's reference unbound (`uvm_phase.svh:593:86`).
    auto emitIoRanges34 = [&](const slang::ast::FormalArgumentSymbol& arg0,
                              UHDM::io_decl* io0, const std::string& ioFull,
                              UHDM::instance* tsInst0, bool hoist135 = false) {
        const slang::ast::FormalArgumentSymbol* arg = &arg0;
        UHDM::io_decl* io = io0;
        // Unpacked-array formals carry one range per unpacked dimension;
        // a PARAM-sized dim ([CNT]) stays symbolic, scoped at the formal
        // (work@top.F.SRC.CNT) — Surelog (ArrayExprFuncArg).
        if (arg->getDeclaredType() &&
            arg->getDeclaredType()->getType().getCanonicalType().kind ==
                SymbolKind::FixedSizeUnpackedArrayType)
            if (auto* ranges = buildUnpackedRanges(
                    *arg, io, ioFull)) {
                io->Ranges(ranges);
                // § clsMethodDimRefColons410 (R11U410_CLSDIMREF_OFF; cases
                // tests/probe/r11u410repro/cases/PD; sv-tests
                // generic/member/class_member_test_19.sv) — inside a CLASS
                // method (prototype, in-body or package class) a param-sized
                // formal dim's reference is named `<formal>::N`, the class
                // separator, where a module subroutine's is `<formal>.N`.
                if (classScope && lawOn(410, "R11U410_CLSDIMREF_OFF"))
                    for (auto* r410 : *ranges) {
                        auto* ro410 = r410 ? r410->Right_expr() : nullptr;
                        if (ro410 && ro410->UhdmType() == UHDM::uhdmoperation &&
                            ((UHDM::operation*)ro410)->Operands())
                            for (auto* o410 : *((UHDM::operation*)ro410)->Operands())
                                if (o410->UhdmType() == UHDM::uhdmref_obj) {
                                    auto* rr = (UHDM::ref_obj*)o410;
                                    std::string dotted = ioFull + "." + std::string(rr->VpiName());
                                    if (rr->VpiFullName() == dotted) {
                                        rr->VpiFullName(ioFull + "::" +
                                                        std::string(rr->VpiName()));
                                        lawTrace(410, "clsMethodDimRefColons410",
                                                 std::string(rr->VpiFullName()));
                                    }
                                }
                    }
            }
        // A DYNAMIC-array formal (`input real driver []`) gets the
        // unsized range Surelog mints for an unsized_dimension:
        // [0 : "unsized"] (CompileExpression.cpp paUnsized_dimension).
        if (arg->getDeclaredType() &&
            arg->getDeclaredType()->getType().getCanonicalType().kind ==
                SymbolKind::DynamicArrayType) {
            const syntax::VariableDimensionSyntax* undim = nullptr;
            if (auto* dsyn = arg->getSyntax())
                if (dsyn->kind == syntax::SyntaxKind::Declarator)
                    for (auto dim : dsyn->as<syntax::DeclaratorSyntax>().dimensions)
                        if (!dim->specifier) {
                            undim = dim;
                            break;
                        }
            if (undim) {
                auto* r = s.MakeRange();
                r->VpiParent(io);
                setLoc(r, undim->sourceRange());
                auto* lc = s.MakeConstant();
                lc->VpiParent(r);
                lc->VpiDecompile("0");
                lc->VpiSize(64);
                lc->VpiValue("UINT:0");
                lc->VpiConstType(vpiUIntConst);
                setLoc(lc, undim->sourceRange());
                lc->VpiEndColumnNo(lc->VpiColumnNo() + 1);
                r->Left_expr(lc);
                auto* rc = s.MakeConstant();
                rc->VpiParent(r);
                rc->VpiDecompile("unsized");
                rc->VpiSize(0);
                rc->VpiValue("STRING:unsized");
                rc->VpiConstType(vpiStringConst);
                setLoc(rc, undim->sourceRange());
                rc->VpiEndColumnNo(rc->VpiColumnNo() + 1);
                r->Right_expr(rc);
                auto* rv = s.MakeRangeVec();
                rv->push_back(r);
                io->Ranges(rv);
            }
        }
        // A QUEUE formal (`ref string i[$]`) carries the range Surelog
        // mints for a `$` dimension: [0 : $].  Surelog has no queue arm —
        // it compiles the dimension as an ORDINARY expression, where `$`
        // becomes a vpiUnboundedConst (CompileExpression.cpp:3516), and
        // then SKIPS the `-1` decrement it applies to a sized dimension
        // because that const type marks the dimension associative
        // (:4094), so the bound is the `$` constant itself.  The left
        // bound is the same UINT:0 as the other unpacked arms and (unlike
        // the unsized arm) carries no location of its own; the range and
        // the right bound sit at the `$` token.  Measured on the UVM
        // corpus: 225 io_decls, every one of them a queue formal.
        if (arg->getDeclaredType() &&
            arg->getDeclaredType()->getType().getCanonicalType().kind ==
                SymbolKind::QueueType) {
            std::vector<const syntax::QueueDimensionSpecifierSyntax*>
                qspecs;
            if (auto* dsyn = arg->getSyntax())
                if (dsyn->kind == syntax::SyntaxKind::Declarator)
                    for (auto dim :
                         dsyn->as<syntax::DeclaratorSyntax>().dimensions)
                        if (dim->specifier &&
                            dim->specifier->kind ==
                                syntax::SyntaxKind::QueueDimensionSpecifier)
                            qspecs.push_back(&dim->specifier->as<
                                syntax::QueueDimensionSpecifierSyntax>());
            UHDM::VectorOfrange* qrv = nullptr;
            // One range per `$` dimension: `ref int f[$][$]` carries two.
            for (auto* qspec : qspecs) {
                auto* r = s.MakeRange();
                r->VpiParent(io);
                setLoc(r, qspec->dollar.range());
                auto* lc = s.MakeConstant();
                lc->VpiParent(r);
                lc->VpiDecompile("0");
                lc->VpiSize(64);
                lc->VpiValue("UINT:0");
                lc->VpiConstType(vpiUIntConst);
                r->Left_expr(lc);
                auto* rc = s.MakeConstant();
                rc->VpiParent(r);
                rc->VpiDecompile("$");
                rc->VpiSize(1);
                rc->VpiValue("STRING:$");
                rc->VpiConstType(vpiUnboundedConst);
                setLoc(rc, qspec->dollar.range());
                r->Right_expr(rc);
                if (!qrv)
                    qrv = s.MakeRangeVec();
                qrv->push_back(r);
            }
            if (qrv)
                io->Ranges(qrv);
        }
        // § assocIoRange9 — an ASSOCIATIVE formal (`ref int c[string]`,
        // `ref int e[p1idx]`) carries one io_decl range per written
        // dimension, and Surelog's range compiler takes a DIFFERENT arm
        // per spelling because its GRAMMAR does:
        //   `[<type keyword>]`, `[*]` parse as paAssociative_dimension
        //      (CompileExpression.cpp:4187) -> [UINT:0 : STRING:
        //      "associative"], the index typespec riding the right
        //      constant as a ref_typespec; only the RANGE is spanned
        //      (at the brackets), neither constant is;
        //   `[<identifier>]` parses as a paConstant_expression -- a SIZE
        //      (:4037) -- so the right bound is the ordinary
        //      `<expr> - 1` decrement (:4137): an operation vpiSubOp
        //      over a ref_obj naming the index type and an INT:1
        //      constant, range/operation/ref_obj all at the identifier
        //      span, the left UINT:0 and the `1` unspanned (and the `1`
        //      unparented -- Surelog never sets its parent).
        // slang draws the same line: parsePrimaryExpression sends a type
        // KEYWORD to parseDataType and an identifier to parseName, so the
        // dimension's selector expression kind is the discriminator
        // (the same test emitAssocDims already makes for class props).
        if (arg->getDeclaredType() &&
            arg->getDeclaredType()->getType().getCanonicalType().kind ==
                SymbolKind::AssociativeArrayType) {
            // `ioFull` arrives as a parameter.
            std::vector<const Type*> aidx;
            for (const Type* cur9 =
                     &arg->getDeclaredType()->getType();;) {
                auto& cc9 = cur9->getCanonicalType();
                if (cc9.kind != SymbolKind::AssociativeArrayType)
                    break;
                aidx.push_back(cc9.as<AssociativeArrayType>().indexType);
                cur9 = &cc9.as<AssociativeArrayType>().elementType;
            }
            std::vector<const syntax::VariableDimensionSyntax*> adims;
            if (auto* dsyn = arg->getSyntax())
                if (dsyn->kind == syntax::SyntaxKind::Declarator)
                    for (auto dim :
                         dsyn->as<syntax::DeclaratorSyntax>().dimensions)
                        adims.push_back(dim);
            UHDM::VectorOfrange* arv = nullptr;
            for (size_t i9 = 0; i9 < aidx.size() && i9 < adims.size();
                 i9++) {
                auto* d9 = adims[i9];
                // The selector expression, when the dimension was written
                // as one (`[*]` has no selector at all).
                const syntax::ExpressionSyntax* sx9 = nullptr;
                if (d9->specifier)
                    if (auto* rd9 = d9->specifier->as_if<
                            syntax::RangeDimensionSpecifierSyntax>())
                        if (rd9->selector->kind ==
                            syntax::SyntaxKind::BitSelect)
                            sx9 = rd9->selector
                                      ->as<syntax::BitSelectSyntax>()
                                      .expr.get();
                bool named9 =
                    sx9 && (sx9->kind == syntax::SyntaxKind::IdentifierName ||
                            sx9->kind == syntax::SyntaxKind::ScopedName);
                auto* r9 = s.MakeRange();
                r9->VpiParent(io);
                auto* lc9 = s.MakeConstant();
                lc9->VpiParent(r9);
                lc9->VpiDecompile("0");
                lc9->VpiSize(64);
                lc9->VpiValue("UINT:0");
                lc9->VpiConstType(vpiUIntConst);
                r9->Left_expr(lc9);
                if (named9) {
                    setLoc(r9, sx9->sourceRange());
                    auto* op9 = s.MakeOperation();
                    op9->VpiParent(r9);
                    op9->VpiOpType(vpiSubOp);
                    setLoc(op9, sx9->sourceRange());
                    auto* ops9 = s.MakeAnyVec();
                    auto* ro9 = s.MakeRef_obj();
                    ro9->VpiParent(op9);
                    std::string in9;
                    if (sx9->kind == syntax::SyntaxKind::IdentifierName)
                        in9 = std::string(
                            sx9->as<syntax::IdentifierNameSyntax>()
                                .identifier.valueText());
                    else {
                        in9 = sx9->toString();
                        while (!in9.empty() &&
                               std::isspace((unsigned char)in9.front()))
                            in9.erase(in9.begin());
                        while (!in9.empty() &&
                               std::isspace((unsigned char)in9.back()))
                            in9.pop_back();
                    }
                    ro9->VpiName(in9);
                    ro9->VpiFullName(ioFull + "::" + in9);
                    setLoc(ro9, sx9->sourceRange());
                    // § assocIdxNameHoistNet135
                    if (hoist135 && aidx[i9] &&
                        assocIdxNameHoistable135(*aidx[i9], sx9))
                        hoistAssocIdxName135(ro9, in9, sx9->sourceRange());
                    ops9->push_back(ro9);
                    auto* one9 = s.MakeConstant();
                    one9->VpiValue("INT:1");
                    one9->VpiConstType(vpiIntConst);
                    one9->VpiSize(64);
                    ops9->push_back(one9);
                    op9->Operands(ops9);
                    r9->Right_expr(op9);
                }
                else {
                    setLoc(r9, d9->sourceRange());
                    auto* rc9 = s.MakeConstant();
                    rc9->VpiParent(r9);
                    rc9->VpiDecompile("associative");
                    rc9->VpiSize(0);
                    rc9->VpiValue("STRING:associative");
                    rc9->VpiConstType(vpiStringConst);
                    if (aidx[i9])
                        if (auto* its9 = assocIndexTs(*aidx[i9], *arg)) {
                            // § sharedAliasNoStamp41, same invariant as the
                            // body-local arm.  INERT here today and recorded
                            // as such: this branch is the !named9 half, so the
                            // index was written as a type KEYWORD and can
                            // never resolve to a TypeAlias — the guard exists
                            // so the invariant holds by GREP at every
                            // assocIndexTs stamp site rather than by
                            // re-deriving the grammar split.
                            const bool sh9 = isSharedAliasTs(*aidx[i9], its9) ||
                                             isTdVecClone42(its9);
                            if (sx9 && !sh9)
                                setLoc(its9, sx9->sourceRange());
                            // The index typespec is a package-scope
                            // object like the formal's own (uhdm-cmp
                            // recurses a typespec's Instance).
                            if (tsInst0 && !its9->Instance() && !sh9)
                                its9->Instance(importCopyTsInst
                                                   ? importCopyTsInst
                                                   : tsInst0);
                            auto* irt9 = s.MakeRef_typespec();
                            irt9->VpiParent(rc9);
                            irt9->VpiFullName(ioFull);
                            irt9->Actual_typespec(its9);
                            rc9->Typespec(irt9);
                        }
                    r9->Right_expr(rc9);
                }
                if (!arv)
                    arv = s.MakeRangeVec();
                arv->push_back(r9);
            }
            if (arv)
                io->Ranges(arv);
        }
    };
    auto* baseScopeInst = pkgScopeInst;
    for (auto* memberPtr : items) {
        auto& member = *memberPtr;
        // `pure virtual` class methods have no body: slang keeps them as
        // prototypes, Surelog still emits the task/function shell (vpiDPIPure).
        // An `extern` prototype whose definition sits OUT OF BODY is emitted
        // as its own method listing (the class's first group): vpiMethod 1,
        // vpiAccessType 2 (vpiExternAcc), the DECLARED visibility (`new`
        // included, unlike an in-class constructor), vpiVirtual as written,
        // and NO Stmt. It runs the ordinary subroutine path over the
        // definition's SubroutineSymbol — the formals and return type are the
        // same objects the prototype declares — then stops before the body.
        const MethodPrototypeSymbol* protoOf = nullptr;
        const SubroutineSymbol* subPtr = nullptr;
        if (classScope && !onlySub && member.kind == SymbolKind::MethodPrototype) {
            auto& mp = member.as<MethodPrototypeSymbol>();
            if (!mp.flags.has(MethodFlags::Pure)) {
                auto* impl9 = mp.getSubroutine();
                if (!impl9 || !impl9->getSyntax() || !isOutOfBody(impl9))
                    continue;
                protoOf = &mp;
                subPtr = impl9;
            }
        }
        if (classScope && !onlySub && !protoOf &&
            member.kind == SymbolKind::MethodPrototype) {
            auto& mp = member.as<MethodPrototypeSymbol>();
            if (!mp.flags.has(MethodFlags::Pure))
                continue;
            auto* pt = mp.subroutineKind == SubroutineKind::Function
                           ? (UHDM::task_func*)s.MakeFunction()
                           : (UHDM::task_func*)s.MakeTask();
            pt->VpiName(mp.name);
            pt->VpiFullName(joinPath(prefix, mp.name));
            pt->VpiParent(m);
            pt->VpiMethod(true);
            pt->VpiVisibility(mp.visibility == Visibility::Protected
                                  ? 2
                                  : (mp.visibility == Visibility::Local ? 3 : 1));
            if (mp.isVirtual())
                pt->VpiVirtual(true);
            pt->VpiDPIPure(true);
            if (auto psyn = mp.getSyntax())
                setLoc(pt, psyn->parent && psyn->parent->kind ==
                                               syntax::SyntaxKind::ClassMethodPrototype
                               ? psyn->parent->sourceRange()
                               : psyn->sourceRange());
            // § pureVirtProtoSpan137 (r11u137) — golden's pure virtual
            // TASK ends at its prototype (the `;` is not in it: 10:5-10:33
            // for `pure virtual task door_fsm();`, ClassMini), and a pure
            // virtual FUNCTION ends at its last qualifier (`pure virtual`,
            // 3:5-3:17 for `pure virtual function int f();`), where ours
            // spanned the whole ClassMethodPrototype with its `;`.  Grid
            // tests/probe/r11u137repro/grid/pv.  Switch:
            // R11U137_PUREVIRTSPAN_OFF.
            if (auto psyn = mp.getSyntax(); psyn && lawOn(137, "R11U137_PUREVIRTSPAN_OFF")) {
                const syntax::ClassMethodPrototypeSyntax* cmp137 = nullptr;
                if (psyn->kind == syntax::SyntaxKind::ClassMethodPrototype)
                    cmp137 = &psyn->as<syntax::ClassMethodPrototypeSyntax>();
                else if (psyn->parent &&
                         psyn->parent->kind == syntax::SyntaxKind::ClassMethodPrototype)
                    cmp137 = &psyn->parent->as<syntax::ClassMethodPrototypeSyntax>();
                if (cmp137) {
                    auto st137 = cmp137->sourceRange().start();
                    // § methodSpanSkipsAttrs144 (r11u144) — an attribute
                    // instance is not part of a method's span: golden starts
                    // at the first qualifier (`(* keep *) pure virtual
                    // function int f;` 2:14, grid at).  Switch:
                    // R11U144_METHATTR_OFF.
                    if (!cmp137->attributes.empty() &&
                        !cmp137->qualifiers.empty() &&
                        lawOn(144, "R11U144_METHATTR_OFF"))
                        st137 = cmp137->qualifiers[0].range().start();
                    if (mp.subroutineKind == SubroutineKind::Function) {
                        // § pureVirtProtoSpan137, v11u137 refinement: the
                        // end is the `virtual` keyword of
                        // `pure virtual`, not a later qualifier (golden
                        // 3:3-3:15 for `pure virtual protected function int
                        // f();`, where the last qualifier read 3:25).
                        // Switch: R11V137_PVQUAL_OFF.
                        bool end137 = false;
                        if (!envSet("R11V137_PVQUAL_OFF") && !envSet("R11V137_OFF"))
                            for (auto q137 : cmp137->qualifiers)
                                if (q137.kind == parsing::TokenKind::VirtualKeyword) {
                                    end137 = true;
                                    setLoc(pt, SourceRange(st137, q137.range().end()));
                                    break;
                                }
                        if (!end137 && !cmp137->qualifiers.empty())
                            setLoc(pt, SourceRange(st137, cmp137->qualifiers.back()
                                                              .range()
                                                              .end()));
                    }
                    else
                        setLoc(pt, SourceRange(st137,
                                               cmp137->prototype->sourceRange().end()));
                }
            }
            // § ifaceMethodProto595 (r11u595, R11U595_IFACEMETHOD_OFF; cases
            // tests/probe/r11u595repro/cases/M) — a method of an INTERFACE
            // class is compiled from its Interface_class_method node
            // (Surelog v1.94 CompileClass.cpp compile(): `case
            // paInterface_class_method: compile_class_method_`), whose
            // task/function is anchored at the prototype itself: it spans the
            // `function`/`task` keyword to the prototype's `)` (golden
            // 4:16-4:41 / 5:16-5:24 where the `virtual class` twin reads
            // 4:3-4:15 / 5:3-5:24, grid g0 vc/ic) and carries neither
            // vpiVirtual nor vpiDPIPure (the twin carries both).
            if (auto* ps595 = mp.getParentScope();
                ps595 && ps595->asSymbol().kind == SymbolKind::ClassType &&
                ps595->asSymbol().as<ClassType>().isInterface &&
                lawOn(595, "R11U595_IFACEMETHOD_OFF")) {
                const syntax::SyntaxNode* pr595 = mp.getSyntax();
                if (pr595 && pr595->kind == syntax::SyntaxKind::ClassMethodPrototype)
                    pr595 = pr595->as<syntax::ClassMethodPrototypeSyntax>().prototype;
                if (pr595) {
                    lawTrace(595, "§ ifaceMethodProto595", std::string(mp.name));
                    pt->VpiVirtual(false);
                    pt->VpiDPIPure(false);
                    setLoc(pt, pr595->sourceRange());
                }
            }
            // § pureVirtRet10 — a PURE VIRTUAL function prototype still
            // carries its Return variable, anchored at the return-type token
            // with a ref_typespec to that type, exactly as a defined function
            // does; only the body and the io_decls are absent.  Surelog
            // compiles the prototype's return through the same
            // compileVariable path, so the object kind follows the ordinary
            // return rules (repro t6: `pure virtual function Inner pvc(int
            // a);` -> class_var, `... int pvi();` -> int_var, `... string
            // pvs();` -> string_var, and a pure virtual TASK gets none).
            // Reach: 25 `Return | class_var vs <null>` rows on BuildUVMPkg
            // (uvm_coreservice_t's 16 pure-virtual getters alone) and the
            // same shape on all four UVM tests.
            if (mp.subroutineKind == SubroutineKind::Function &&
                !mp.getReturnType().isVoid()) {
                // § implicitRetSigningIsIntVar70, site 3 of 4 — the PURE
                // VIRTUAL prototype (arm a4 cells 12:27 `pv_u` and 13:27
                // `pv_s`, both golden int_var + vpiSigned:1 + logic_typespec).
                // THE RETURN-TYPE SYNTAX IS HOISTED ABOVE THE FACTORY for this
                // one reason: a prototype has no FunctionDeclaration, so
                // `returnTypeSyntax(sub)` cannot serve it and the predicate
                // needs the FunctionPrototypeSyntax's own returnType.  The
                // block below is byte-for-byte the one that used to sit AFTER
                // the factory call; only its position moved.
                const syntax::DataTypeSyntax* prsyn = nullptr;
                if (auto* psyn0 = mp.getSyntax()) {
                    if (psyn0->kind == syntax::SyntaxKind::ClassMethodPrototype)
                        psyn0 = psyn0->as<syntax::ClassMethodPrototypeSyntax>()
                                    .prototype;
                    if (psyn0 &&
                        psyn0->kind == syntax::SyntaxKind::FunctionPrototype)
                        prsyn = psyn0->as<syntax::FunctionPrototypeSyntax>()
                                    .returnType;
                }
                auto* prv = makeReturnVar(s, mp.getReturnType(),
                                          implicitRetWrittenSigning70(prsyn));
                // § externProtoBareTdRet747 at the PURE VIRTUAL prototype:
                // the same compile of the prototype's own spelling (UVM
                // uvm_cache's `pure virtual function optional_keys keys();`).
                const int pk747 = protoBareClsArrTdRet747(mp) != 0 &&
                                          lawOn(747, "R11U747_PROTOBARETDRET_OFF")
                                      ? protoBareClsArrTdRet747(mp)
                                      : 0;
                if (pk747) {
                    prv = pk747 == 1 ? (UHDM::variables*)s.MakeRef_var()
                                     : (UHDM::variables*)s.MakeArray_var();
                    lawTrace(747, "§ externProtoBareTdRet747", "pure " + std::string(mp.name));
                }
                // § atomVarSignedWritten68, site 1 of 7 — a PURE VIRTUAL
                // prototype's synthesized return var (arm a5 cell 18:25).
                clearNamedAtomSigned68(prv, mp.getReturnType());
                prv->VpiFullName(pt->VpiFullName());
                prv->VpiParent(pt);
                {
                    tfContext = true;
                    auto* pts = makeTypespec(mp, prsyn);
                    tfContext = false;
                    if (pts) {
                        // The class-handle return typespec is ANONYMOUS and
                        // uninstanced, the same rule the DEFINED function's
                        // return already follows (the makeTypespec naming
                        // walk cannot see it: a prototype's parent scope IS
                        // the class, with no subroutine in between, so it
                        // takes the class-PROPERTY arm and keeps the name).
                        // ...only for a class named DIRECTLY: an ALIAS shares
                        // the typedef's typespec object with every other use,
                        // so renaming it there would corrupt them.
                        if (pts->UhdmType() == UHDM::uhdmclass_typespec &&
                            mp.getReturnType().kind == SymbolKind::ClassType) {
                            pts->VpiName("");
                            pts->Instance(nullptr);
                        }
                        auto* prt = s.MakeRef_typespec();
                        prt->VpiFullName(pt->VpiFullName());
                        prt->VpiParent(prv);
                        prt->Actual_typespec(pts);
                        if (pk747 == 1)
                            if (auto l747 = typedefTs.find(&mp.getReturnType());
                                l747 != typedefTs.end() && l747->second)
                                prt->Actual_typespec(l747->second);
                        prv->Typespec(prt);
                        copyLoc(prv, pts);
                        // § pureVirtRetAtTypeToken231 (r11u231, map 14's
                        // N0120: the `catch` enum_var of
                        // `pure virtual function action_e catch();`, nine UVM
                        // row-modes, golden 29246:25-29246:33 where ours read
                        // the typedef's declaration 28907:3-28907:58) — the
                        // prototype's return variable is located at the
                        // WRITTEN return type (compileVariable's
                        // populateCoreMembers on the data type node), not at
                        // the typespec it binds: copyLoc above gave it the
                        // typedef's own span when the return type names a
                        // typedef (an alias of a class too: `item_t get2()`
                        // reads the ref_var at the token, grid PV v06).  Only
                        // a named return type that is a typedef; a class named
                        // directly keeps the rule it has.  Grid
                        // tests/probe/r11u231repro/cases/PV.
                        // Switch R11U231_PVRETTOK_OFF.
                        if (prsyn && prsyn->kind == syntax::SyntaxKind::NamedType &&
                            mp.getReturnType().kind != SymbolKind::ClassType &&
                            prsyn->sourceRange().start() != SourceLocation::NoLocation &&
                            lawOn(231, "R11U231_PVRETTOK_OFF")) {
                            setLoc(prv, prsyn->sourceRange());
                            prv->VpiFile(fullFilePath(prsyn->sourceRange().start()));
                            lawTrace(231, "pureVirtRetAtTypeToken231", std::string(mp.name));
                        }
                        // § pureProtoInlineAggSpans301 (r11u301, pass 299's
                        // residue 3: v11u299repro VR/vr08) — the pure virtual
                        // twin of § inlineAggReturnVarSpan299: Surelog compiles
                        // the prototype's return through the same
                        // compileVariable, so an inline packed struct or union
                        // return type with packed dimensions spans its return
                        // variable over the whole written type (golden vr08
                        // logic_var 3:25-3:66 where ours read 3:25-3:38).
                        // Grid tools/probe/r11u301repro/cases/PA.  Switch
                        // R11U301_PUREAGG_OFF.
                        if (prsyn &&
                            (prsyn->kind == syntax::SyntaxKind::StructType ||
                             prsyn->kind == syntax::SyntaxKind::UnionType) &&
                            !prsyn->as<syntax::StructUnionTypeSyntax>().dimensions.empty() &&
                            prv->UhdmType() == UHDM::uhdmlogic_var &&
                            prsyn->sourceRange().start() != SourceLocation::NoLocation &&
                            lawOn(301, "R11U301_PUREAGG_OFF")) {
                            auto o301 = std::make_tuple(prv->VpiLineNo(), prv->VpiColumnNo(),
                                                        prv->VpiEndLineNo(), prv->VpiEndColumnNo());
                            setLoc(prv, prsyn->sourceRange());
                            if (o301 != std::make_tuple(prv->VpiLineNo(), prv->VpiColumnNo(),
                                                        prv->VpiEndLineNo(), prv->VpiEndColumnNo()))
                                lawTrace(301, "pureProtoInlineAggSpans301", "ret " + std::string(mp.name));
                        }
                    }
                }
                ((UHDM::function*)pt)->Return(prv);
            }
            // § pureVirtIoDecls30 — a PURE VIRTUAL prototype carries its
            // FORMALS too.  § pureVirtRet10's aside ("only the body and the
            // io_decls are absent") was never measured: t40a reads golden's
            // `pure virtual function void pv_defint(int k = 3)` with a full
            // io_decl — name, vpiDirection, a ref_typespec to the same
            // typespec object an in-class method's formal takes (int_typespec
            // with NO vpiInstance; a named typedef's is the shared, stamped
            // one) and the default value under the very same
            // § noDirNamedTypeDefaultDropped30 rule (`pv_defenum(e40_t e=E1)`
            // drops it, `pv_definput(input e40_t e=E1)` keeps it).  Reach: the
            // whole 107-row io_decl population deficit on every UVM-4 test —
            // uvm_factory (39 rows), uvm_recorder (19), uvm_report_server
            // (18), uvm_coreservice_t, uvm_link_base, uvm_subscriber, ... —
            // every one of them an abstract UVM base class.
            // The prototype takes no funcMap/subMap registration: nothing
            // binds to a pure virtual's formals, there being no body.
            if (!mp.getArguments().empty()) {
                auto* pios = s.MakeIo_declVec();
                for (auto* parg : mp.getArguments()) {
                    auto* pio = s.MakeIo_decl();
                    pio->VpiName(parg->name);
                    pio->VpiParent(pt);
                    switch (parg->direction) {
                        case ArgumentDirection::In:
                            pio->VpiDirection(vpiInput);
                            break;
                        case ArgumentDirection::Out:
                            pio->VpiDirection(vpiOutput);
                            break;
                        case ArgumentDirection::InOut:
                            pio->VpiDirection(vpiInout);
                            break;
                        case ArgumentDirection::Ref:
                            pio->VpiDirection(vpiRef);
                            break;
                        default:
                            break;
                    }
                    setLoc(pio, nameSpan(parg->location, parg->name));
                    const syntax::DataTypeSyntax* ptsyn =
                        parg->getDeclaredType()->getTypeSyntax();
                    if (auto* dv0 = parg->getDefaultValue()) {
                        bool wroteDir0 = true;
                        for (auto q0 = parg->getSyntax(); q0; q0 = q0->parent)
                            if (q0->kind == syntax::SyntaxKind::FunctionPort) {
                                wroteDir0 = q0->as<syntax::FunctionPortSyntax>()
                                                .direction.valid();
                                break;
                            }
                        bool bareTy0 = false;
                        if (ptsyn &&
                            ptsyn->kind == syntax::SyntaxKind::NamedType) {
                            auto nk0 = ptsyn->as<syntax::NamedTypeSyntax>()
                                           .name->kind;
                            bareTy0 =
                                nk0 == syntax::SyntaxKind::IdentifierName ||
                                nk0 == syntax::SyntaxKind::ClassName;
                        }
                        // § typedFormalKeepsDefault614, SITE 2 of 2 (the
                        // pure virtual prototype's formal; grid cell
                        // cases/D/d11_purevirt_null).
                        bool keep0 = wroteDir0 || !bareTy0;
                        if (!keep0 &&
                            lawOn(614, "R11U614_TYPEDDEFAULT_OFF") &&
                            !(dvOwnPkgParam614(*dv0, mp.getParentScope()) &&
                              fixOn(614, "R11V614_PKGPARAMDV_OFF"))) {
                            keep0 = true;
                            lawTrace(614, "§ typedFormalKeepsDefault614",
                                     std::string(parg->name));
                        }
                        // § pkgParamDefaultIsRef747, the pure virtual
                        // prototype (an in-class listing: the reference is
                        // bare; golden D d01..d08).
                        const bool pkgDv747p =
                            dvOwnPkgParam614(*dv0, mp.getParentScope()) &&
                            lawOn(747, "R11U747_PKGPARAMDV_OFF");
                        if (!keep0 && pkgDv747p &&
                            lawOn(614, "R11U614_TYPEDDEFAULT_OFF")) {
                            keep0 = true;
                            lawTrace(747, "§ pkgParamDefaultIsRef747",
                                     "kept " + std::string(parg->name));
                        }
                        if (keep0) {
                            NetMap pmap;
                            // § formalDefaultBindsLikeBody13, SITE 2 of 2.  A
                            // `pure virtual` prototype is an IN-CLASS listing
                            // and nothing else — the keyword exists only inside
                            // a virtual class and it has no out-of-body form —
                            // so the body window it is bound in is
                            // classMethodNoBind = TRUE, unconditionally, and
                            // the formals map stays empty because that silence
                            // would swallow it anyway.  Arm v1 `v13::v_enumi`
                            // (`pure virtual function int v_enumi(int v =
                            // E13_B);`) is the cell: golden leaves the
                            // enum_const BARE and we bound it.
                            bool savedCMNB13p = classMethodNoBind;
                            classMethodNoBind = true;
                            // § formalDefaultNamedThroughFormal191, SITE 2
                            // of 2 (the pure virtual prototype's formal).
                            std::string pScope191(pt->VpiFullName());
                            auto k191 = stripImplicitConv(*dv0).kind;
                            if (!pScope191.empty() && !parg->name.empty() &&
                                k191 != ExpressionKind::NamedValue &&
                                k191 != ExpressionKind::IntegerLiteral &&
                                k191 != ExpressionKind::UnbasedUnsizedIntegerLiteral &&
                                k191 != ExpressionKind::StringLiteral &&
                                k191 != ExpressionKind::RealLiteral &&
                                k191 != ExpressionKind::NullLiteral &&
                                r191TF("R11U191_REFFULL_OFF")) {
                                pScope191 = joinRef(pScope191, parg->name);
                                tr191TF("formalDefaultNamedThroughFormal191");
                            }
                            const void* savedPure747 = pureDvScope747();
                            if (pkgDv747p) {
                                pureDvScope747() = mp.getParentScope();
                                if (!parg->name.empty())
                                    pScope191 = joinRef(
                                        std::string(pt->VpiFullName()),
                                        parg->name);
                                lawTrace(747, "§ pkgParamDefaultIsRef747",
                                         std::string(parg->name));
                            }
                            auto* pde =
                                emitExpr(*dv0, nullptr, pScope191, pmap);
                            pureDvScope747() = savedPure747;
                            classMethodNoBind = savedCMNB13p;
                            // § pkgDefaultRefParentIsIoDecl747v, the pure
                            // virtual prototype's io_decl (u01 13:56).
                            if (pde && pkgDv747p && !pde->VpiParent() &&
                                pde->UhdmType() != UHDM::uhdmconstant &&
                                fixOn(747, "R11V747_DVPARENT_OFF")) {
                                pde->VpiParent(pio);
                                lawTrace(747, "§ pkgDefaultRefParentIsIoDecl747v",
                                         "pure " + std::string(parg->name));
                            }
                            if (pde)
                                pio->Expr((UHDM::expr*)pde);
                        }
                    }
                    // A pure virtual's formal takes the SAME written-name
                    // laws a defined method's does — the prototype is not a
                    // different compile, it is the same declaration without a
                    // body.  `uvm_port_component_base::get_connected_to(ref
                    // uvm_port_list list)` is 4 of
                    // § pkgContainerTdFormalListing34's 20 rows and is a pure
                    // virtual, which is how the arm found this path at all.
                    UHDM::ref_typespec* prt0 = nullptr;
                    auto mkPrt34 = [&]() {
                        if (!prt0) {
                            prt0 = s.MakeRef_typespec();
                            prt0->VpiFullName(std::string(pt->VpiFullName()) +
                                              sep + std::string(parg->name));
                            prt0->VpiParent(pio);
                        }
                        return prt0;
                    };
                    UHDM::typespec* pts0 = nullptr;
                    if (auto pbtp34 = baseTypeParamName34(ptsyn);
                        !pbtp34.empty()) {
                        auto* pu34 = s.MakeUnsupported_typespec();
                        pu34->VpiName(pbtp34);
                        if (ptsyn)
                            setLoc(pu34, ptsyn->sourceRange());
                        pts0 = pu34;
                    }
                    else if (auto pcsn34 = classScopedUnsupName34(ptsyn);
                             !pcsn34.empty()) {
                        auto* pu34 = s.MakeUnsupported_typespec();
                        pu34->VpiName(pcsn34);
                        if (ptsyn)
                            setLoc(pu34, ptsyn->sourceRange());
                        pts0 = pu34;
                    }
                    else {
                        // Only mint the ref when the listing law can fire:
                        // it registers the deferred re-point against it.
                        bool pvia34 = false;
                        if (writtenPkgTdAlias33(ptsyn, pvia34))
                            pts0 = writtenPkgTdListingTs34(ptsyn, mkPrt34());
                    }
                    if (!pts0) {
                        tfContext = true;
                        pts0 = makeTypespec(*parg, ptsyn);
                        tfContext = false;
                        // § pureVirtFormalSignKwTrim247 (law at
                        // pureProtoNoDirKw247).
                        if (pts0 && pts0->VpiName().empty() &&
                            lawOn(247, "R11U247_PUREFORMAL_OFF"))
                            if (auto* ity247 = pureProtoNoDirKw247(*parg)) {
                                auto kr247 = ity247->keyword.range();
                                if (kr247.start() != SourceLocation::NoLocation &&
                                    (ity247->signing.valid() ||
                                     !ity247->dimensions.empty())) {
                                    setLoc(pts0, kr247);
                                    lawTrace(247, "pureVirtFormalSignKwTrim247",
                                          std::string(parg->name));
                                }
                            }
                    }
                    // § pureProtoFormalTdCopy749 (r11u749,
                    // R11U749_PUREFORMALTD_OFF; grid tools/probe/r11u749repro,
                    // CLAUSES) -- a PURE VIRTUAL prototype's formal written as
                    // a typedef of the prototype's OWN class binds what the
                    // same formal of a method with a body binds: a per-formal
                    // copy, unparented, named by the typedef, spanned at the
                    // written type name, its vpiTypedefAlias a ref_typespec
                    // (full name the typedef's) to the typedef's object, a
                    // vector's range its own (golden K/k_int_pure against
                    // K/k_int_body and A/a01: the two goldens are one object
                    // shape; Surelog's CompileType.cpp compileDatastructure-
                    // Typespec clones a SimpleType typedef's typespec with a
                    // Typedef_alias for each compileTfPortList).  An inherited
                    // typedef (C/c02, the extending interface class of
                    // 8.26.3--type_access_extends) binds the typedef itself,
                    // and so does a typedef whose target is written as a
                    // name, with or without packed dimensions (K/k_tdtd_pure,
                    // K/k_tdvec_pure): the target must be an integer-type
                    // keyword.  A class target binds the class (K/k_cls_pure);
                    // a scoped name (A/a15: golden an unnamed copy at the
                    // qualifier), an enum, a string and a real target abstain.
                    if (pts0 && ptsyn && ptsyn->kind == syntax::SyntaxKind::NamedType &&
                        ptsyn->as<syntax::NamedTypeSyntax>().name->kind ==
                            syntax::SyntaxKind::IdentifierName &&
                        lawOn(749, "R11U749_PUREFORMALTD_OFF"))
                        if (auto adt749 = parg->getDeclaredType();
                            adt749 && adt749->getType().kind == SymbolKind::TypeAlias)
                            if (auto* asc749 = adt749->getType().getParentScope();
                                asc749 && asc749 == mp.getParentScope() &&
                                asc749->asSymbol().kind == SymbolKind::ClassType)
                                if (auto* asyn749 = adt749->getType().getSyntax();
                                    asyn749 &&
                                    asyn749->kind == syntax::SyntaxKind::TypedefDeclaration)
                                    if (auto* tt749 = adt749->getType()
                                                          .as<TypeAliasType>()
                                                          .targetType.getTypeSyntax();
                                        tt749 && syntax::IntegerTypeSyntax::isKind(tt749->kind))
                                    if (auto tit749 = typedefTs.find(&adt749->getType());
                                        tit749 != typedefTs.end() && tit749->second == pts0) {
                                        UHDM::typespec* tw749 = nullptr;
                                        switch (pts0->UhdmType()) {
                                        case UHDM::uhdmint_typespec: {
                                            auto* x = s.MakeInt_typespec();
                                            x->VpiSigned(((UHDM::int_typespec*)pts0)->VpiSigned());
                                            tw749 = x;
                                            break;
                                        }
                                        case UHDM::uhdminteger_typespec: {
                                            auto* x = s.MakeInteger_typespec();
                                            x->VpiSigned(((UHDM::integer_typespec*)pts0)->VpiSigned());
                                            tw749 = x;
                                            break;
                                        }
                                        case UHDM::uhdmbyte_typespec: {
                                            auto* x = s.MakeByte_typespec();
                                            x->VpiSigned(((UHDM::byte_typespec*)pts0)->VpiSigned());
                                            tw749 = x;
                                            break;
                                        }
                                        case UHDM::uhdmshort_int_typespec: {
                                            auto* x = s.MakeShort_int_typespec();
                                            x->VpiSigned(((UHDM::short_int_typespec*)pts0)->VpiSigned());
                                            tw749 = x;
                                            break;
                                        }
                                        case UHDM::uhdmlong_int_typespec: {
                                            auto* x = s.MakeLong_int_typespec();
                                            x->VpiSigned(((UHDM::long_int_typespec*)pts0)->VpiSigned());
                                            tw749 = x;
                                            break;
                                        }
                                        case UHDM::uhdmbit_typespec: {
                                            auto* a = (UHDM::bit_typespec*)pts0;
                                            auto* x = s.MakeBit_typespec();
                                            x->VpiVector(a->VpiVector());
                                            x->VpiSigned(a->VpiSigned());
                                            x->Ranges(lawSOwnRangeVec739(s, a->Ranges(), x));
                                            tw749 = x;
                                            break;
                                        }
                                        // § pureProtoTimeCopy749v (v11u749,
                                        // R11V749_TIMECOPY_OFF) -- a `time`
                                        // target gets the copy too (golden
                                        // VP/q_time; pass 414's in-body twin
                                        // writes it, VS/s11_time_body).
                                        case UHDM::uhdmtime_typespec:
                                            if (fixOn(749, "R11V749_TIMECOPY_OFF"))
                                                tw749 = s.MakeTime_typespec();
                                            break;
                                        case UHDM::uhdmlogic_typespec: {
                                            auto* a = (UHDM::logic_typespec*)pts0;
                                            if (a->Elem_typespec())
                                                break;
                                            auto* x = s.MakeLogic_typespec();
                                            x->VpiVector(a->VpiVector());
                                            x->VpiSigned(a->VpiSigned());
                                            x->Ranges(lawSOwnRangeVec739(s, a->Ranges(), x));
                                            tw749 = x;
                                            break;
                                        }
                                        default:
                                            break;
                                        }
                                        if (tw749) {
                                            tw749->VpiName(adt749->getType().name);
                                            setLoc(tw749, ptsyn->sourceRange());
                                            auto* al749 = s.MakeRef_typespec();
                                            al749->VpiFullName(std::string(adt749->getType().name));
                                            al749->VpiParent(tw749);
                                            al749->Actual_typespec(pts0);
                                            tw749->Typedef_alias(al749);
                                            pts0 = tw749;
                                            lawTrace(749, "§ pureProtoFormalTdCopy749",
                                                     std::string(parg->name));
                                        }
                                    }
                    if (pts0) {
                        mkPrt34()->Actual_typespec(pts0);
                        pio->Typespec(prt0);
                        // § pureProtoInlineAggSpans301 — the formal twin of
                        // § inlineAggFormalTypeSpan299: compileTfPortList runs
                        // over the prototype's own list, so a formal written
                        // with an inline struct or union type spans the whole
                        // written type when a direction keyword precedes it
                        // and the keyword alone when none does (golden
                        // v11u299repro VP/vp08 packed_array_typespec
                        // 3:45-3:86 where ours read 3:45-3:58).  Switch
                        // R11U301_PUREAGG_OFF.
                        if (ptsyn &&
                            (ptsyn->kind == syntax::SyntaxKind::StructType ||
                             ptsyn->kind == syntax::SyntaxKind::UnionType) &&
                            (pts0->UhdmType() == UHDM::uhdmstruct_typespec ||
                             pts0->UhdmType() == UHDM::uhdmunion_typespec ||
                             pts0->UhdmType() == UHDM::uhdmpacked_array_typespec) &&
                            lawOn(301, "R11U301_PUREAGG_OFF")) {
                            const syntax::FunctionPortSyntax* fp301 = nullptr;
                            for (auto q = parg->getSyntax(); q; q = q->parent) {
                                if (q->kind == syntax::SyntaxKind::FunctionPort) {
                                    fp301 = &q->as<syntax::FunctionPortSyntax>();
                                    break;
                                }
                                if (q->kind == syntax::SyntaxKind::ClassMethodPrototype)
                                    break;
                            }
                            if (fp301 && fp301->dataType == ptsyn) {
                                SourceRange r301 =
                                    fp301->direction.valid()
                                        ? ptsyn->sourceRange()
                                        : ptsyn->as<syntax::StructUnionTypeSyntax>()
                                              .keyword.range();
                                if (r301.start() != SourceLocation::NoLocation) {
                                    auto o301 = std::make_tuple(
                                        pts0->VpiLineNo(), pts0->VpiColumnNo(),
                                        pts0->VpiEndLineNo(), pts0->VpiEndColumnNo());
                                    setLoc(pts0, r301);
                                    if (o301 != std::make_tuple(pts0->VpiLineNo(),
                                                                pts0->VpiColumnNo(),
                                                                pts0->VpiEndLineNo(),
                                                                pts0->VpiEndColumnNo()))
                                        lawTrace(301, "pureProtoInlineAggSpans301",
                                              "formal " + std::string(parg->name) +
                                                  (fp301->direction.valid() ? " dir"
                                                                            : " nodir"));
                                }
                            }
                        }
                        // § tfArgScalarTdWriter223 — the pure virtual
                        // prototype's formal (compileTfPortList over the
                        // prototype's own list).
                        if (ptsyn &&
                            ptsyn->kind == syntax::SyntaxKind::NamedType &&
                            ptsyn->as<syntax::NamedTypeSyntax>().name->kind ==
                                syntax::SyntaxKind::IdentifierName &&
                            lawOn(223, "R11U223_SCALARTDTOK_OFF"))
                            formalTdTok223().push_back({prt0, ptsyn->sourceRange()});
                    }
                    // § pureVirtIoRanges34 — the prototype's formal carries
                    // the SAME io_decl ranges a defined method's does; the
                    // instance a class method's typespecs take is null, which
                    // is exactly what the ordinary path computes here.
                    emitIoRanges34(*parg, pio,
                                   std::string(pt->VpiFullName()) + sep +
                                       std::string(parg->name),
                                   nullptr);
                    pios->push_back(pio);
                }
                pt->Io_decls(pios);
            }
            // § externProtoInBodyCallBinds12 — SITE 1 of 2, the PURE VIRTUAL
            // prototype.  slang answers a call to a pure method with the STUB
            // SubroutineSymbol `MethodPrototypeSymbol::getSubroutine()` mints
            // (SubroutineSymbols.cpp `createFromPrototype`), and that stub is in
            // no scope's member list and in no map — which is why every such
            // call fell into § classCallNoLink12 with no link at all.  Key the
            // prototype object by that stub, in DECLARATION ORDER: the bodies
            // below are emitted from the same loop, so a body sees exactly the
            // prototypes written ABOVE it.  Arm v1 `call_pv`, arm v2 `call_mpv`.
            if (pt->UhdmType() == UHDM::uhdmfunction)
                if (auto* stub12 = mp.getSubroutine())
                    classProtoFn12[stub12] = (UHDM::function*)pt;
            tfs->push_back(pt);
            continue;
        }
        if (!protoOf) {
            if (member.kind != SymbolKind::Subroutine)
                continue;
            if (onlySub && &member != onlySub)
                continue;
            subPtr = &member.as<SubroutineSymbol>();
        }
        auto& sub = *subPtr;
        // Class scopes skip slang's implicit built-ins (randomize etc.).
        if (classScope && !sub.getSyntax())
            continue;
        // A DPI import declared at COMPILATION-UNIT scope is not in the
        // model at all: Surelog binds the prototype for name resolution but
        // never writes it, so the design carries no vpiTaskFunc for it and
        // calls to it get NO vpiFunction link. Measured on a golden pair --
        // the same import inside a module IS emitted (work@m.dtick), and a
        // plain $unit-scope function IS emitted with its call link, so the
        // rule is DPI-import x unit-scope, not "unit scope" (DelayAssign).
        // § unitDpiImportListed560 (r11u560, R11U560_UNITDPI_OFF; grid
        // tools/probe/r11u560repro/cases/UD) supersedes that rule on this
        // matrix: Surelog v1.92 compiles a file-scope `import "DPI-C"`
        // prototype onto the FileContent (CompileFileContent.cpp:103-120,
        // commit 36d9a5bcbe: compileFunctionPrototype / compileTaskPrototype,
        // insertFunction / insertTask), so the design's vpiTaskFunc lists it
        // in source order with the `$unit` functions and a call links it
        // (golden v11u416repro VO/vo06: pf, cf, F; `cf(3)` -> function cf).
        if (scopeSym9->kind == SymbolKind::CompilationUnit &&
            (sub.flags & MethodFlags::DPIImport) != MethodFlags::None) {
            if (!lawOn(560, "R11U560_UNITDPI_OFF"))
                continue;
            lawTrace(560, "unitDpiImportListed560", std::string(sub.name));
        }
        // An out-of-body DEFINITION is not a method listing: vpiMethod is 0
        // (1 only for `new`, which Surelog still marks a method), the
        // vpiVisibility is the flat default 1 (unset for `new`), there is no
        // vpiAccessType, and vpiVirtual never rides it even when the
        // PROTOTYPE is virtual — the definition carries the body instead.
        bool oob = isOutOfBody(&member);
        bool oobCtor = oob && sub.name == "new";
        // § qualifiedCtorLosesPortListAndBody27 — CompileClass.cpp walks
        // `func_decl` past the class-item qualifiers to CLASSIFY the method
        // (:455), but then hands compileClassConstructorDeclaration the
        // UNADVANCED `fC->Child(id)` (:585) — which, when the constructor is
        // written `local`/`protected`/`static`, is the QUALIFIER node.
        // compileFunction re-runs setFuncTaskQualifiers internally
        // (CompileStmt.cpp:2304) and so is immune; the constructor routine is
        // not, and every node it derives from `Tf_port_list =
        // fC->Child(nodeId)` comes out invalid.  Measured (t37f, three arms
        // and two controls): the constructor keeps its name, vpiMethod and
        // return class_var and loses its io_decls, its whole body and the
        // return var's span.  This is all 21 `uvm_*_phase::new`
        // (`protected function new(string name="build"); super.new(name);`).
        bool qualCtor27 = false;
        if ((sub.flags & MethodFlags::Constructor) != MethodFlags::None)
            if (auto* csyn27 = sub.getSyntax())
                if (const syntax::SyntaxNode* p27 = csyn27->parent)
                    if (auto* cm27 =
                            p27->as_if<syntax::ClassMethodDeclarationSyntax>())
                        qualCtor27 = !cm27->qualifiers.empty();
        // § qualifiedLifetimeMethodLosesNamePortsBody46 — the SAME unadvanced
        // node, one function further along, and it costs the NAME as well.
        //
        // `CompileClass::compile_class_method_` hands `compileFunction` the
        // unadvanced `fC->Child(id)`, i.e. the QUALIFIER node.
        // `setFuncTaskQualifiers` unwraps a `Function_declaration` into its
        // child ONLY in its very first `if` (CompileStmt.cpp:1844), which is
        // reached only when the node handed in IS that Function_declaration —
        // with a qualifier in front, the qualifier loop consumes the qualifier
        // and RETURNS the Function_declaration still wrapped.  `compileFunction`
        // then takes `Child()` of it, which is the LIFETIME node whenever the
        // declaration writes `automatic`/`static`, instead of the
        // Function_body_declaration.  Everything derived from there comes out
        // invalid: the NAME, the `Tf_port_list` and the body.  vpiVisibility
        // survives (its own `if` did fire) and vpiAutomatic does NOT (its `if`
        // never saw the node) — which is exactly the field-for-field shape of
        // golden's object.
        //
        // MEASURED, not inferred, on three arms: t64a crosses `local` x
        // `automatic` x a two-token return type against six control spellings
        // and REFUTES BOTH of the handoff's candidate distinguishers (`local`
        // alone is named: f_loc_2tok, f_loc_1tok; a two-token `int unsigned`
        // return alone is named: f_auto_2tok, f_2tok).  t64b adds `protected`
        // (same artifact, vpiVisibility 2) and the multi-method collapse.  t64c
        // adds `virtual` and class-item `static` (same artifact) plus the
        // controls for each qualifier alone and for a lifetime alone, and its
        // c66c cell shows a written `static` LIFETIME does it too.
        //
        // Corpus reach is ONE object, and it is the whole remaining BuildUVMPkg
        // residue: `uvm_pkg.sv:75228 local function automatic int unsigned
        // ceil(...)` in class uvm_reg_map — confirmed to be the SAME object
        // behind LSTOTAL 2, r10uvm23m tf=2, IOTOTAL 2 and IOTOTAL2 3.  A census
        // over BOTH corpora (every UVM version included) finds exactly four
        // qualifier+lifetime sites: this one, its uvm_reg_map.svh original, and
        // two in Ibex (SLANG_REJECT).  uhdm2rtlil has none.
        //
        // NOT IMPLEMENTED, MEASURED AND RECORDED: when a class holds SEVERAL
        // such methods they COLLAPSE onto one object (t64a's six -> one
        // `function ''` at the LAST one's line but with the FIRST one's KIND;
        // t64b's c65d -> one, taking the last one's visibility) — and t64b's
        // c65b shows the collapse is not even uniform across kinds.  No corpus
        // test has two in one class, so this emits one stub per declaration and
        // leaves the collapse to the arm's record rather than guessing at it.
        // PROTOTYPES and OUT-OF-BODY definitions are excluded for the same
        // reason: they run through a different Surelog entry point
        // (`Method_prototype` / a package-scope compile) and no golden was read.
        bool qualLifetime46 = false;
        if (classScope && !protoOf && !oob && !cloneMode)
            if (auto* fsyn46 = sub.getSyntax())
                if (const syntax::SyntaxNode* p46 = fsyn46->parent)
                    if (auto* cm46 =
                            p46->as_if<syntax::ClassMethodDeclarationSyntax>())
                        if (!cm46->qualifiers.empty())
                            if (auto* fd46 =
                                    fsyn46->as_if<
                                        syntax::FunctionDeclarationSyntax>())
                                qualLifetime46 =
                                    !fd46->prototype->lifetime.valueText()
                                         .empty();
        // The OWNER path golden's stub carries in place of a full name: the
        // CLASS's own full name.  `prefix` here is the scope path WITH its
        // trailing separator (joinPath only appends the leaf), so drop it.
        std::string qualLifeOwner46 = prefix;
        if (qualLifeOwner46.size() >= 2 &&
            qualLifeOwner46.compare(qualLifeOwner46.size() - 2, 2, "::") == 0)
            qualLifeOwner46.resize(qualLifeOwner46.size() - 2);
        else if (!qualLifeOwner46.empty() && qualLifeOwner46.back() == '.')
            qualLifeOwner46.pop_back();
        // The CLASS's own copy of an out-of-body body is where Surelog's
        // module hoist re-binds unresolvable property names (the package
        // clone's stay unbound) — see classPropRefs.
        inClassBodyEmit = oob && classScope && !cloneMode;
        // § pkgVarBindsOnlyThroughInstance88 — the COMPLEMENT of the flag
        // above WITHIN a class: a method written inside the class body.  Read
        // straight off the same two locals that decide `pkgScopeInst` below
        // (`classScope && !oob` is exactly the case that leaves it null), so
        // the gate and the instance it models can never drift apart.
        inBodyClassMethod88 = classScope && !oob;
        // § dpiExportedPkgSubBareOwnTdUnsupported170 — the home package of a
        // package subroutine whose `export "DPI-C"` is written ABOVE its
        // definition.  Read off the SUBROUTINE's own declaring scope, not the
        // package being emitted, so a WILDCARD-IMPORT CLONE re-emitted into
        // another package keeps the same answer (golden degrades the clone's
        // copy too, and stamps it with the DECLARING package).
        dpiExportPkgHome170 =
            (!classScope && dpiExportPrecedesDef170(sub)) ? sub.getParentScope()
                                                          : nullptr;
        // § withIterRefBindsHoistNet75 — the same body's home PACKAGE, as a
        // slang symbol, for the refs that carry none of their own.  `body` IS
        // the class scope here (classScope), so its parent scope is the
        // package the class was declared in.
        classBodyHomePkg75 = nullptr;
        if (inClassBodyEmit)
            if (auto* cps75 = body.asSymbol().getParentScope();
                cps75 && cps75->asSymbol().kind == SymbolKind::Package)
                classBodyHomePkg75 = &cps75->asSymbol();
        // § pkgFreeSubRefVarHoistNet117 — the SAME pointer for the other body
        // kind Surelog's late binder treats identically (see UhdmExporter.h):
        // a package's OWN free function or task.  `homePkgSym` is already
        // `(pkgScope && !classScope) ? &body.asSymbol() : nullptr`, i.e. the
        // package itself, so the two states can never drift apart.
        //   * `pkgTopEmit` — the ELABORATED (top) package view ONLY.  Golden
        //     binds the wire on the `uhdmtopPackages` copy and leaves the
        //     `uhdmallPackages` copy unbound, and `design::Compare` walks
        //     AllPackages FIRST, so the def copy must stay as it is.
        //   * `!pkgImportCloneEmit` — a WILDCARD-IMPORT clone re-emitted into
        //     an IMPORTING package is not the home body; its home package is
        //     the importer, which is not where golden's pool lives.  Zero
        //     corpus HIT cells sit in a clone (the fence's four are all
        //     `uvm_pkg::uvm_process_report_message`, the home body).
        pkgFreeSubHomePkg117 = nullptr;
        if (pkgScope && !classScope && !cloneMode && pkgTopEmit &&
            !pkgImportCloneEmit)
            pkgFreeSubHomePkg117 = homePkgSym;
        // The instance every typespec minted for THIS subroutine takes.
        UHDM::instance* tsInst = (pkgScope && !classScope)
                                     ? (UHDM::instance*)m
                                     : (oob ? oobHomePkg : nullptr);
        pkgScopeInst = (pkgScope && !classScope) ? baseScopeInst : tsInst;
        bool isFunc = sub.subroutineKind == SubroutineKind::Function;
        // § fnLocalParamRangeNet — the subroutine's OWN declaration types
        // (return, formals, body locals) are compiled with its parameters out
        // of scope; a range bound naming one falls through to the module-level
        // late binding, which mints an implicit wire.  Both the scope and the
        // module to mint into must be live before the FIRST of those typespecs
        // is built (the return type, well ahead of the body).
        fnDeclTsSub = &sub;
        if (m->UhdmType() == UHDM::uhdmmodule_inst) {
            implicitNetModule = (UHDM::module_inst*)m;
            implicitNetPrefix = prefix;
        }
        // A DPI-EXPORTED subroutine is emitted as a function (even a task)
        // carrying DPI export attributes.
        bool dpiExport = false;
        const syntax::SyntaxNode* dpiExportSyn = nullptr;
        for (auto& ex : comp.getDPIExports())
            if (ex.subroutine == &sub) {
                dpiExport = true;
                dpiExportSyn = ex.syntax;
                break;
            }
        // § dpiExportListedAtExportItem216 — `getDPIExports()` is resolved ONCE,
        // inside `Compilation::elaborate()`, over the scopes reachable from
        // `getRoot()`; slang auto-instantiates only modules and programs as
        // tops, so a never-instantiated INTERFACE definition (which we still
        // list, because Surelog lists it in `AllInterfaces`) has its body
        // elaborated after that resolution and its export directives are never
        // resolved.  Surelog reads the export item straight out of the item
        // walk, so read it from the syntax too.  Both fences are on
        // `dpiExportItem216`.
        // (r10v216) Computed ONCE for the whole iteration: the fallback below,
        // the `pkgTfOrder9` key and the listing key all mean the same thing —
        // "this subroutine's own `export "DPI-C"` item, written ABOVE it".
        const syntax::SyntaxNode* dpiExportAbove216 =
            classScope ? nullptr : dpiExportItem216(sub);
        if (!dpiExport && dpiExportAbove216) {
            dpiExport = true;
            dpiExportSyn = dpiExportAbove216;
        }
        if (dpiExport)
            isFunc = true;
        std::string fullName = prefix.empty() ? std::string(sub.name)
                                              : joinPath(prefix, sub.name);
        // § unitOobFuncOnDesign402 — named `cls::f` on the design.
        const bool unitOobFn402 = designScope && g_unitOobEmit402 == &member;
        if (unitOobFn402)
            fullName = std::string(body.asSymbol().name) + "::" + std::string(sub.name);

        // Reuse a shell created by an early (param-init) call site. Package
        // top-view re-emission must NOT reuse the def copy — a shell is
        // recognizable by its still-empty fullname.
        UHDM::task_func* tf = nullptr;
        bool reusedShell = false;
        if (auto sit = subMap.find(&sub);
            !protoOf && sit != subMap.end() && sit->second.tf &&
            (sharedScope || tfShells.count(sit->second.tf))) {
            tf = sit->second.tf;
            reusedShell = !sharedScope;
            tfShells.erase(sit->second.tf);
        }
        if (!tf)
            tf = isFunc ? (UHDM::task_func*)s.MakeFunction()
                        : (UHDM::task_func*)s.MakeTask();
        tf->VpiName(sub.name);
        tf->VpiFullName(fullName);
        if (unitOobFn402)
            tf->VpiName(fullName);
        // § qualifiedLifetimeMethodLosesNamePortsBody46 — no name, and the full
        // name stops at the CLASS (`uvm_pkg::uvm_reg_map`, not `...::ceil`),
        // because both come from the same invalid node.
        if (qualLifetime46) {
            tf->VpiName("");
            tf->VpiFullName(qualLifeOwner46);
        }
        tf->VpiParent(m);
        tfHomeSub9[tf] = &sub;
        // § cloneAggTsAtHomeListing241 — the importer copies (law and drain
        // at UhdmExporter exportDesign).
        if (pkgImportCloneEmit)
            g_cloneTf241.push_back(tf);
        // The def-view package listing names its clone "class::method" and
        // parents it at the package; the fullname is unchanged.
        if (cloneMode) {
            tf->VpiName(std::string(((UHDM::class_defn*)m)->VpiName()) +
                        "::" + std::string(sub.name));
            tf->VpiParent(pkgClassTfClone);
        }
        // An out-of-body DEFINITION carries vpiInstance = the HOME PACKAGE in
        // BOTH listings (Surelog compiles the definition in the package's
        // scope, not the class header's — the PROTOTYPE, compiled with the
        // class header, carries none).
        if (oob && oobHomePkg)
            tf->Instance(oobHomePkg);
        // A class CONSTRUCTOR carries no vpiVisibility (Surelog) — but an
        // `extern` PROTOTYPE of one does (vpiVisibility 1).
        if (protoOf) {
            tf->VpiVisibility(protoOf->visibility == Visibility::Protected ? 2
                              : protoOf->visibility == Visibility::Local   ? 3
                                                                          : 1);
            tf->VpiAccessType(2); // vpiExternAcc
            // The WRITTEN `virtual` keyword only: slang's isVirtual() is also
            // true for a method that merely OVERRIDES a virtual one
            // (svunit_testcase::report), where Surelog stamps nothing.
            if (protoOf->flags.has(MethodFlags::Virtual))
                tf->VpiVirtual(true);
        }
        else if (!(classScope && sub.name == "new"))
            tf->VpiVisibility(
                oob ? 1
                    : (classScope ? (sub.visibility == Visibility::Protected
                                         ? 2
                                         : (sub.visibility == Visibility::Local
                                                ? 3
                                                : 1))
                                  : 1));
        if (!protoOf && !oob && classScope &&
            (sub.flags & MethodFlags::Virtual) != MethodFlags::None)
            tf->VpiVirtual(true);
        bool dpiImport = (sub.flags & MethodFlags::DPIImport) != MethodFlags::None;
        if (dpiImport) {
            tf->VpiAccessType(4);
            // § dpiPureStamped560 (r11u560, R11U560_DPIPURE_OFF; grid
            // tools/probe/r11u560repro/cases/UD ud03, ud05) -- the `pure` of a
            // DPI import is vpiDPIPure: CompileHelper::setFuncTaskQualifiers
            // walks the DPI header's keywords and its Pure_keyword arm stamps
            // it (Surelog src/DesignCompile/CompileStmt.cpp:2199-2203), at
            // module scope and at file scope alike.
            if (sub.flags.has(MethodFlags::Pure) &&
                lawOn(560, "R11U560_DPIPURE_OFF"))
                tf->VpiDPIPure(true);
            if ((sub.flags & MethodFlags::DPIContext) != MethodFlags::None)
                tf->VpiDPIContext(true);
            tf->VpiDPICStr(2);
        }
        else if (dpiExport) {
            tf->VpiAccessType(3);
            tf->VpiDPICStr(2);
            // § dpiExportOwnAutomatic734 (r11u734, R11U734_DPIEXPAUTO_OFF;
            // grid tools/probe/r11u734repro/cases/D) — an exported
            // subroutine written `automatic` keeps vpiAutomatic beside its
            // DPI marks, as any subroutine that says it itself (golden D/d03
            // against D/d05, the same export without the keyword; in a
            // generate block D/d01 against D/d04).
            if (!classScope && lawOn(734, "R11U734_DPIEXPAUTO_OFF"))
                if (auto lsyn734 = sub.getSyntax())
                    if (auto* fd734 =
                            lsyn734->as_if<syntax::FunctionDeclarationSyntax>();
                        fd734 && fd734->prototype &&
                        fd734->prototype->lifetime.valueText() == "automatic") {
                        tf->VpiAutomatic(true);
                        lawTrace(734, "§ dpiExportOwnAutomatic734",
                                 std::string(tf->VpiFullName()));
                    }
        }
        else if (sub.defaultLifetime == VariableLifetime::Automatic &&
                 !classScope) {
            // ...but only when the subroutine SAYS `automatic` itself. slang
            // reports the effective lifetime, which a `module automatic`
            // header hands down to every subroutine in it; Surelog reads the
            // declaration's own qualifier and leaves the inherited case
            // unmarked (FuncStatic: `module automatic test(); function
            // integer accumulate2(...)` carries no vpiAutomatic).
            bool ownAuto9 = true;
            if (auto lsyn9 = sub.getSyntax())
                if (auto* fd9 = lsyn9->as_if<syntax::FunctionDeclarationSyntax>())
                    ownAuto9 = fd9->prototype->lifetime.valueText() == "automatic";
            if (ownAuto9)
                tf->VpiAutomatic(true);
        }
        // § clsMethodOwnAutomatic462 (r11u462, uvm_use_models_pipelined_
        // get_put's third face, pass 461's decode: golden's
        // `task automatic dummy_response();` in class mbus_pipelined_check_seq
        // carries vpiAutomatic:1, ours none) — the branch above skips class
        // scope because slang reports every class method automatic; Surelog
        // reads the declaration's own lifetime keyword there too, so a class
        // method (in the body or an out-of-body definition) written with
        // `automatic` is marked.  A method with a qualifier in front
        // (`static`, `virtual`, `local`, `protected`) is one Surelog's class
        // compile misnames after the class and leaves unmarked (grid TA ta03,
        // ta05), so it abstains.  Grid tools/probe/r11u462repro/cases/TA.
        // Switch R11U462_CLSMETHODAUTO_OFF.
        else if (classScope && !dpiImport && !dpiExport && !protoOf &&
                 lawOn(462, "R11U462_CLSMETHODAUTO_OFF")) {
            if (auto lsyn462 = sub.getSyntax())
                if (auto* fd462 = lsyn462->as_if<syntax::FunctionDeclarationSyntax>();
                    fd462 && fd462->prototype &&
                    fd462->prototype->lifetime.valueText() == "automatic") {
                    bool qual462 = false;
                    const syntax::SyntaxNode* par462 = lsyn462->parent;
                    if (par462 && par462->kind == syntax::SyntaxKind::ClassMethodDeclaration)
                        qual462 = !par462->template as<syntax::ClassMethodDeclarationSyntax>()
                                       .qualifiers.empty();
                    if (!qual462) {
                        tf->VpiAutomatic(true);
                        lawTrace(462, "clsMethodOwnAutomatic462",
                                 std::string(tf->VpiFullName()));
                    }
                }
        }
        // An `extern` PROTOTYPE spans its own declaration, and the same
        // qualifier-collapse artifact applies as for `static`: a FUNCTION
        // prototype collapses onto the `extern` token alone, a TASK
        // prototype keeps the whole declaration up to (but not including)
        // its semicolon. Measured on every svunit prototype.
        if (protoOf) {
            if (auto psyn9 = protoOf->getSyntax()) {
                const auto* holder9 =
                    psyn9->kind == syntax::SyntaxKind::ClassMethodPrototype
                        ? &psyn9->as<syntax::ClassMethodPrototypeSyntax>()
                    : psyn9->parent && psyn9->parent->kind ==
                                           syntax::SyntaxKind::ClassMethodPrototype
                        ? &psyn9->parent->as<syntax::ClassMethodPrototypeSyntax>()
                        : nullptr;
                SourceRange r9 = psyn9->sourceRange();
                if (holder9 && !holder9->qualifiers.empty()) {
                    auto q9 = holder9->qualifiers[0].range();
                    r9 = protoOf->subroutineKind == SubroutineKind::Function
                             ? q9
                             : SourceRange(q9.start(),
                                           holder9->prototype->sourceRange().end());
                }
                setLoc(tf, r9);
            }
        }
        // An exported FUNCTION locates at the export DIRECTIVE's span
        // (an exported TASK keeps its definition span).
        else if (dpiExportSyn && sub.subroutineKind == SubroutineKind::Function)
            setLoc(tf, dpiExportSyn->sourceRange());
        else if (auto syn = sub.getSyntax()) {
            // A STATIC class method spans only its `static` qualifier token
            // (a Surelog populateCoreMembers artifact).
            const syntax::SyntaxNode* qualHolder =
                classScope && syn->parent &&
                        syn->parent->kind == syntax::SyntaxKind::ClassMethodDeclaration
                    ? syn->parent
                    : nullptr;
            bool staticSpan = false;
            bool virtualQual = false;
            // § classMethodQualSpan144 (r11u144) — measured on golden, grid
            // tools/probe/r11u144repro/grid/vf: a class FUNCTION written with
            // class-item qualifiers spans its FIRST qualifier token, `virtual`
            // included (`virtual function void f();` 2:3-2:10, `virtual
            // protected function` on `virtual`), while a class TASK spans the
            // whole declaration whatever its qualifiers (`static task`,
            // `protected virtual task`, `virtual protected task`: 2:3-3:10).
            // Switch: R11U144_METHQUALSPAN_OFF.
            static const bool mq144 = lawOn(144, "R11U144_METHQUALSPAN_OFF");
            const bool isFn144 =
                sub.subroutineKind == SubroutineKind::Function;
            if (qualHolder && mq144)
                for (auto q : qualHolder->as<syntax::ClassMethodDeclarationSyntax>()
                                  .qualifiers) {
                    bool cq144 =
                        q.kind == slang::parsing::TokenKind::StaticKeyword ||
                        q.kind == slang::parsing::TokenKind::LocalKeyword ||
                        q.kind == slang::parsing::TokenKind::ProtectedKeyword ||
                        q.kind == slang::parsing::TokenKind::VirtualKeyword;
                    if (!cq144)
                        continue;
                    if (isFn144) {
                        setLoc(tf, q.range());
                        staticSpan = true;
                    }
                    else
                        virtualQual = true;
                    break;
                }
            if (qualHolder && !mq144)
                for (auto q : qualHolder->as<syntax::ClassMethodDeclarationSyntax>()
                                  .qualifiers) {
                    // `static` / `local` / `protected` collapse the span onto
                    // the qualifier token itself.
                    if (q.kind == slang::parsing::TokenKind::StaticKeyword ||
                        q.kind == slang::parsing::TokenKind::LocalKeyword ||
                        q.kind == slang::parsing::TokenKind::ProtectedKeyword) {
                        setLoc(tf, q.range());
                        staticSpan = true;
                        break;
                    }
                    if (q.kind == slang::parsing::TokenKind::VirtualKeyword)
                        virtualQual = true;
                }
            if (!staticSpan) {
                // A plain `virtual` method spans the WHOLE declaration,
                // qualifier included.
                SourceRange whole144 =
                    virtualQual ? qualHolder->sourceRange() : syn->sourceRange();
                // § methodSpanSkipsAttrs144 — ...but not its attributes
                // (`(* keep *) virtual task t();` 2:14-3:10, grid at/fe).
                if (virtualQual && lawOn(144, "R11U144_METHATTR_OFF")) {
                    auto& cmd144 =
                        qualHolder->as<syntax::ClassMethodDeclarationSyntax>();
                    if (!cmd144.attributes.empty() && !cmd144.qualifiers.empty())
                        whole144 = SourceRange(cmd144.qualifiers[0].range().start(),
                                               whole144.end());
                }
                setLoc(tf, whole144);
            }
        }
        // § unitTaskListed556 -- a `$unit` TASK is compiled with isMethod
        // false (CompileFileContent.cpp:125-128, `compileTask(..., false)`),
        // so it carries no vpiMethod where a `$unit` function does (golden
        // r11u408repro UT ut04: twice vpiMethod 1, t2 none).
        bool unitTask556 = designScope && !protoOf && !classScope &&
                           sub.subroutineKind == SubroutineKind::Task &&
                           lawOn(556, "R11U556_UNITTASKLISTED_OFF");
        // § unitDpiImportListed560 -- a file-scope DPI prototype is compiled by
        // compileFunctionPrototype / compileTaskPrototype, which never set
        // vpiMethod (golden r11u560repro UD/ud01: function cf, no vpiMethod).
        const bool unitDpi560 =
            designScope && !classScope &&
            sub.flags.has(MethodFlags::DPIImport) &&
            lawOn(560, "R11U560_UNITDPI_OFF");
        if (!unitTask556 && !unitDpi560 &&
            (protoOf || ((designScope || classScope) && (!oob || oobCtor))))
            tf->VpiMethod(true);
        if (!genScope && !designScope && !classScope)
            tf->Instance((UHDM::instance*)m);

        // A class CONSTRUCTOR has no declared return type; Surelog still gives
        // it a class_var return typed by the enclosing class (an unnamed,
        // unlocated class_typespec), anchored at the FIRST formal's name span.
        if (classScope && sub.name == "new" && currentClassDefn) {
            auto* rv = s.MakeClass_var();
            rv->VpiFullName(fullName);
            rv->VpiParent(tf);
            auto args0 = sub.getArguments();
            // ...unless a class-item qualifier displaced the anchor, in which
            // case the `varId` that span comes from is invalid too
            // (§ qualifiedCtorLosesPortListAndBody27, t37f).
            // § externProtoFormalsFromPrototype175, the CONSTRUCTOR half —
            // the class-body listing of an `extern function new(...)` is the
            // prototype compile (compileFunctionPrototype), whose return
            // class_var is never located: golden `class_var` 0:0 with no
            // file (grid f4/a03_ctor).  Switch R11U175_FSPAN_OFF.
            if (!args0.empty() && !qualCtor27 &&
                !(protoOf && lawOn(175, "R11U175_FSPAN_OFF"))) {
                SourceRange rv277 = nameSpan(args0[0]->location, args0[0]->name);
                // § ctorRetVarSiblingSpan277 — Surelog's
                // compileClassConstructorDeclaration locates the class_var at
                // Sibling(Child(first Tf_port_item)): the SECOND child of
                // tf_port_item, whose children are attribute_instance*,
                // tf_port_direction? (`const ref` one node), var_type?,
                // data_type_or_implicit (always a node, zero-width at the
                // name when empty) and the identifier.  With no attribute,
                // direction or var keyword that is the name (the base's span);
                // otherwise the second of those children: `input string s`
                // the data type, `input a` zero-width at the name, `input var
                // int v` the var keyword, `(* k *) input int a` the direction
                // (grid tools/probe/r11u277repro/cases/C; MiniAmiq #241741 /
                // #243118).  Switch R11U277_CTORRETSPAN_OFF.
                if (lawOn(277, "R11U277_CTORRETSPAN_OFF")) {
                    const syntax::SyntaxNode* fp277 = nullptr;
                    for (auto q = args0[0]->getSyntax(); q; q = q->parent)
                        if (q->kind == syntax::SyntaxKind::FunctionPort) {
                            fp277 = q;
                            break;
                        }
                    if (fp277) {
                        auto& fps = fp277->as<syntax::FunctionPortSyntax>();
                        std::vector<SourceRange> kids;
                        for (auto* at : fps.attributes)
                            kids.push_back(at->sourceRange());
                        if (fps.direction.valid() || fps.constKeyword.valid()) {
                            auto d0 = fps.constKeyword.valid() ? fps.constKeyword
                                                               : fps.direction;
                            auto d1 = fps.direction.valid() ? fps.direction
                                                            : fps.constKeyword;
                            kids.push_back(SourceRange(d0.location(),
                                                       d1.range().end()));
                        }
                        if (fps.varKeyword.valid())
                            kids.push_back(fps.varKeyword.range());
                        if (kids.size() >= 1) {
                            const char* how = "dir";
                            SourceRange r;
                            if (kids.size() >= 2) {
                                r = kids[1];
                                how = "second";
                            }
                            else if (fps.dataType &&
                                     fps.dataType->kind ==
                                         syntax::SyntaxKind::ImplicitType &&
                                     (fps.dataType->as<syntax::ImplicitTypeSyntax>()
                                          .signing.valid() ||
                                      !fps.dataType->as<syntax::ImplicitTypeSyntax>()
                                           .dimensions.empty())) {
                                // signing / packed dimensions only: the span
                                // stops at the last of them (the syntax's own
                                // range runs on to its placeholder token).
                                auto& it = fps.dataType->as<syntax::ImplicitTypeSyntax>();
                                auto st = it.signing.valid()
                                              ? it.signing.location()
                                              : it.dimensions[0]->sourceRange().start();
                                auto en = it.dimensions.empty()
                                              ? it.signing.range().end()
                                              : it.dimensions.back()->sourceRange().end();
                                r = SourceRange(st, en);
                                how = "implicit-dims";
                            }
                            else if (fps.dataType &&
                                     fps.dataType->kind !=
                                         syntax::SyntaxKind::ImplicitType &&
                                     fps.dataType->sourceRange().start() !=
                                         SourceLocation::NoLocation) {
                                r = fps.dataType->sourceRange();
                                how = "type";
                            }
                            else {
                                r = SourceRange(args0[0]->location,
                                                args0[0]->location);
                                how = "implicit";
                            }
                            rv277 = r;
                            lawTrace(277, "ctorRetVarSiblingSpan277",
                                  std::string(how) + " " + fullName);
                        }
                    }
                }
                setLoc(rv, rv277);
            }
            auto* cts = s.MakeClass_typespec();
            // ...but only in the CLASS's own listing. The def-view package
            // CLONE of an out-of-body constructor leaves the link null:
            // Surelog compiles that listing before the class_defn exists.
            // (uhdm-dump prints a bare `class_typespec` either way — probe
            // tools/probe/r10dsg.cpp reads the link.)
            if (!cloneMode)
                cts->Class_defn(currentClassDefn);
            // Surelog names this typespec after the class's vpiName, which at
            // compile time is only set for a NESTED class (a top-level class
            // gets its name in the write phase, so its ctor typespec stays
            // anonymous). compileClassConstructorDeclaration, CompileStmt.cpp.
            if (auto* cp9 = currentClassDefn->VpiParent();
                cp9 && cp9->UhdmType() == UHDM::uhdmclass_defn)
                cts->VpiName(currentClassDefn->VpiName());
            // An `extern` ctor PROTOTYPE is different: Surelog compiles the
            // class HEADER, where the definition is already registered, so the
            // typespec takes the class's FULL name (`svunit_pkg::svunit_base`)
            // while the out-of-body DEFINITION's stays anonymous.
            if (protoOf)
                cts->VpiName(currentClassDefn->VpiFullName().empty()
                                 ? currentClassDefn->VpiName()
                                 : currentClassDefn->VpiFullName());
            auto* crt = s.MakeRef_typespec();
            crt->VpiFullName(fullName);
            crt->VpiParent(rv);
            crt->Actual_typespec(cts);
            rv->Typespec(crt);
            ((UHDM::function*)tf)->Return(rv);
        }

        SubInfo si;
        si.tf = tf;
        // Bodies see module-level nets too (shadowed formals override).
        NetMap funcMap;
        if (info)
            funcMap = info->nets;
        // § formalDefaultBindsLikeBody13 — the FORMALS-ONLY half of funcMap,
        // filled in DECLARATION ORDER as each io_decl is built, and read by a
        // later formal's DEFAULT VALUE (see the emission site below).  It is a
        // second map rather than funcMap itself because funcMap starts life
        // holding the enclosing module's NETS: golden binds those in a default
        // value too (arm v2 `mf_net`/`mf_var`, `ifb_net`), but that is a
        // POPULATION this pass measured at ZERO on both corpora and left
        // deliberately (residue R1), and a map that carried them would move
        // cells no census had predicted.
        NetMap dvFormals13;
        TsCache ioTs;

        // A DPI-IMPORT prototype has no returnValVar; synthesize its Return
        // var (anonymous, at the return-type token, ts ref to a fresh ts).
        if (isFunc && !sub.returnValVar && dpiImport && !sub.getReturnType().isVoid()) {
            // § implicitRetSigningIsIntVar70, site 2 of 4.  ZERO POPULATION AND
            // SAID SO: golden emits NO Return var at all for a DPI import whose
            // return type is implicit-plus-signing (arm a4 cell 18:27, golden
            // side empty), so this site's cell is an over-emit we already had
            // and the law only changes its CLASS.  Neither corpus contains the
            // spelling, so it moves no byte; it is gated here rather than left
            // behind so the factory's callers all state the same predicate.
            auto* rv = makeReturnVar(
                s, sub.getReturnType(),
                implicitRetWrittenSigning70(returnTypeSyntax(sub)));
            // § atomVarSignedWritten68, site 2 of 7 — a DPI-IMPORT prototype's
            // synthesized return var (arm a5 cell 27:27).
            clearNamedAtomSigned68(rv, sub.getReturnType());
            rv->VpiFullName(fullName);
            rv->VpiParent(tf);
            if (auto* rsyn = returnTypeSyntax(sub)) {
                tfContext = true;
                auto* ts = makeTypespec(sub, rsyn);
                tfContext = false;
                auto* rt = s.MakeRef_typespec();
                rt->VpiFullName(fullName);
                rt->VpiParent(rv);
                rt->Actual_typespec(ts);
                // A DPI import is a package subroutine like any other: its
                // return typespec takes the package vpiInstance, view-matched
                // (repro r3 `import "DPI-C" function int dpi_chk` — golden
                // p1#DEF in the def listing, p1#TOP in every elaborated one;
                // SeqDriver's 13 uvm_hdl_*/uvm_dpi_* returns x 4 listings).
                if (tsInst) {
                    ts->Instance(importCopyTsInst ? importCopyTsInst : tsInst);
                    stampElemTsInstance(ts, (UHDM::instance*)ts->Instance());
                    if (importCopyTsInst && importCopyTsCollect)
                        importCopyTsCollect->push_back(ts);
                }
                rv->Typespec(rt);
                copyLoc(rv, ts);
            }
            ((UHDM::function*)tf)->Return(rv);
        }
        // § qualifiedLifetimeMethodLosesNamePortsBody46 — the RETURN VAR too.
        // With the data-type node invalid, `returnType->init` never runs and
        // Surelog's default return class is LOGIC, so golden's stub returns a
        // bare `logic_var` carrying ONLY the class's full name: no name, no
        // typespec (not even a ref_typespec) and no location.  Measured on the
        // t64c/c66c cell and on every t64a/t64b stub.  VpiType is a COMPARED
        // field, so emitting our ordinary `int_var` here would keep the object
        // unequal even with the name fixed.
        if (isFunc && qualLifetime46 && !sub.getReturnType().isVoid()) {
            auto* rv46 = s.MakeLogic_var();
            rv46->VpiFullName(qualLifeOwner46);
            rv46->VpiParent(tf);
            ((UHDM::function*)tf)->Return(rv46);
        }
        // § externProtoFormalsFromPrototype175, the RETURN half — the
        // class-body listing of an `extern` method compiles its return
        // variable from the PROTOTYPE's return type (compileFunctionPrototype
        // -> compileVariable over the prototype's Function_data_type), so the
        // return var, its typespec and its range bounds sit at the
        // prototype's return-type token (grid f4/a04_class_formal
        // `extern function item get(...)` 4:21-4:25, f4/a05_ranges
        // `bit [3:0]` 3:21-3:30).  Switch R11U175_FSPAN_OFF.
        auto retTypeSyn175 = [&](const SubroutineSymbol& s175)
            -> const syntax::SyntaxNode* {
            if (protoOf && lawOn(175, "R11U175_FSPAN_OFF"))
                if (const syntax::SyntaxNode* p175 = protoOf->getSyntax()) {
                    if (p175->kind == syntax::SyntaxKind::ClassMethodPrototype)
                        p175 = p175->as<syntax::ClassMethodPrototypeSyntax>()
                                   .prototype;
                    if (p175 &&
                        p175->kind == syntax::SyntaxKind::FunctionPrototype)
                        return p175->as<syntax::FunctionPrototypeSyntax>()
                            .returnType;
                }
            return returnTypeSyntax(s175);
        };
        // Function return: an anonymous variable carrying only the full name,
        // anchored at the return-type syntax like its typespec.
        if (isFunc && !qualLifetime46 && sub.returnValVar &&
            !sub.getReturnType().isVoid()) {
            // A return type Surelog cannot resolve (the cover-cross implicit
            // CrossQueueType) leaves CompileType with no variable class to
            // pick: the return object is a bare ref_var pointing at the
            // unsupported_typespec makeTypespec mints for it (CrossFunc).
            bool crossImplicitRet = false;
            if (sub.getReturnType().kind == SymbolKind::TypeAlias)
                if (auto xsc =
                        sub.getReturnType().as<TypeAliasType>().getParentScope();
                    xsc && xsc->asSymbol().kind == SymbolKind::CoverCrossBody)
                    crossImplicitRet = true;
            // § implicitRetSigningIsIntVar70, site 1 of 4 — THE HEAD'S OWN
            // SITE.  The ordinary return variable: in-class method,
            // out-of-body `extern` body, package-homed free function and
            // module-homed function alike (arm a3 cells 16/24/29/52/59, arm a1
            // cells 8/11/16/19).  `uvm_tr_stream::get_recorders` @371:13 and
            // `uvm_tr_database::get_streams` @186:13 are this cell.
            // § classTdLocalVarKindFollowsCompileOrder10, SITE 3 of 5 — THE
            // RETURN VARIABLE.  Surelog compiles it with the same
            // `compileVariable`, so the same law governs it: grid `g7`'s
            // `r_late_struct` / `r_late_cls` are `class_var` in golden against
            // our `struct_var` / `ref_var`, and `r_ext_early` / `r_ext_own`
            // show the out-of-body arm.  On the corpus this is the
            // `uvm_resource_pool::lookup_name` family — six SeqDriver rows
            // returning `uvm_resource_types::rsrc_q_t`.
            // § externProtoRetVarKindIsPrototypeCompile185 — THE HEAD'S OWN
            // SITE.  In the CLASS-BODY PROTOTYPE listing of an `extern` method
            // (`protoOf` set) Surelog compiles the return variable from the
            // PROTOTYPE, in the class: law 10 must be asked about the
            // MethodPrototypeSymbol, not about the out-of-body definition whose
            // `outOfBlockIndex` and written spelling answer the DEFINITION
            // listing's question.  The BuildUVMPkg head is `uvm_printer::
            // object_printed` returning `uvm_policy::recursion_state_e`
            // (uvm_pkg.sv:19055) — golden `enum_var`, ours `class_var`.  Law,
            // Surelog's two `compileFunction` calls and the golden g7 table:
            // src/EmitHelpers.h.
            UHDM::variables* lateRv10 = nullptr;
            // § tpProtoRetDefaultTs432 — set where § tpRetOobRefVar424 makes
            // the prototype's ref_var; read at the typespec below.
            bool tpProtoRet432 = false;
            // § tpRetOobRefVar424 (r11u424, cases/TP; sv-tests hdlconvertor
            // p193_2) — the CLASS-BODY PROTOTYPE listing of an `extern` method
            // whose return type is the class's TYPE PARAMETER keeps
            // § typeParamRetIsRefVar58's ref_var: `class C #(type T = int);
            // extern static function T f(); endclass` golden ref_var at the
            // prototype's `T`, where § externProtoRetVarKindIsPrototypeCompile185
            // answered class_var (its out-of-body branch models a TYPEDEF's late
            // binding; the prototype compile reads the bound parameter).  The
            // out-of-body DEFINITION listing (`function C::T C::f()`) stays
            // class_var over an unsupported_typespec C::T in golden, as ours
            // is.  A class binding keeps its class_var (the predicate's own
            // exclusion).
            // Switch R11U424_TPRETOOB_OFF.
            if (!crossImplicitRet && protoOf && typeParamVarIsRefVar58(sub.getReturnType()) &&
                lawOn(424, "R11U424_TPRETOOB_OFF") &&
                externProtoRetVarKind185(sub, protoOf) == TdLocalVarKind10::ClassVar) {
                lateRv10 = s.MakeRef_var();
                lawTrace(424, "tpRetOobRefVar424", fullName);
                tpProtoRet432 = true;
            }
            // § externProtoBareTdRet747 (r11u747, R11U747_PROTOBARETDRET_OFF;
            // cases tests/probe/r11u747repro/cases/R) — the class-body
            // prototype of an `extern` function returning a class typedef
            // of an unpacked array by its BARE name is compiled in the
            // class, from the prototype's own spelling, not from the
            // definition's `Owner::td`: an inherited typedef (UVM
            // `extern virtual function optional_keys keys();` in
            // uvm_lru_cache) or one whose base is a name is the ref_var of
            // compileVariable's last arm, the class's own typedef over a
            // keyword base a flat array_var; both bound to the typedef's own
            // listing, never to the definition's placeholder (ours: a
            // class_var over the placeholder, § 185's queue arm).
            int protoTd747 = 0;
            if (!crossImplicitRet && !lateRv10 && protoOf &&
                lawOn(747, "R11U747_PROTOBARETDRET_OFF"))
                if ((protoTd747 = protoBareClsArrTdRet747(*protoOf)) != 0) {
                    lateRv10 = protoTd747 == 1
                                   ? (UHDM::variables*)s.MakeRef_var()
                                   : (UHDM::variables*)s.MakeArray_var();
                    lawTrace(747, "§ externProtoBareTdRet747", fullName);
                }
            if (!crossImplicitRet && !lateRv10)
                switch (externProtoRetVarKind185(sub, protoOf)) {
                    case TdLocalVarKind10::ClassVar:
                        lateRv10 = s.MakeClass_var();
                        break;
                    case TdLocalVarKind10::RefVar:
                        lateRv10 = s.MakeRef_var();
                        break;
                    case TdLocalVarKind10::Resolved:
                        break;
                }
            // § namedBaseUnpackedTdRetVar22 — the UNPACKED-ARRAY typedef
            // return.  It runs only where § classTdLocalVarKindFollowsCompile-
            // Order10 answered `Resolved`, so the OUT-OF-BODY arm that law owns
            // (golden `class_var`, cells `po_q_cls` / `po_q_int` / `po_f_cls`)
            // is untouched, and only where the return type is a typedef with
            // dimensions WRITTEN ON IT.  Law + the 190-cell golden table +
            // the corpus fence: src/EmitHelpers.h.
            if (!crossImplicitRet && !lateRv10)
                switch (unpackedTdRetVarKind22(
                    sub, sub.getReturnType(),
                    curPkgEmitSym && !pkgEmitTopView)) {
                    case UnpackedTdRetKind22::RefVar:
                        lateRv10 = s.MakeRef_var();
                        break;
                    case UnpackedTdRetKind22::ArrayVar:
                        lateRv10 = s.MakeArray_var();
                        break;
                    case UnpackedTdRetKind22::Unchanged:
                        break;
                }
            // § ownNamedAliasRetIsRefVar177 — THE HEAD'S OWN SITE.  A return
            // type written as a BARE NAME resolving to a typedef of a NAMED
            // TYPE declared in the very component compiling this listing has
            // no typespec yet when Surelog's `compileVariable` runs
            // (`ElaborationStep::bindTypedefs_` binds it afterwards), so
            // `getSimpleVarFromTypespec` is never reached and the object is
            // the bare `ref_var` of CompileType.cpp:421.  The SimpleUVM head
            // is `uvm_sequencer_base::get_arbitration` returning
            // `UVM_SEQ_ARB_TYPE` in the package's DEF listing.  Law, the
            // listing axis and the cells that must NOT move: src/EmitHelpers.h.
            if (!crossImplicitRet && !lateRv10 &&
                ownNamedAliasRetIsRefVar177(
                    sub, sub.getReturnType(), curPkgEmitSym && !pkgEmitTopView,
                    pkgClassTfClone != nullptr && !pkgImportCloneEmit))
                lateRv10 = s.MakeRef_var();
            // § builtinClassOutsideClassIsUnsup751 (r11u751,
            // R11U751_BUILTINCLSUNSUP_OFF; cases tests/probe/r11u751repro
            // and the builtin-on grid of tools/probe/r11u751repro) — a
            // subroutine compiled OUTSIDE a class body (a package, module or
            // $unit function, an out-of-body method definition) that names a
            // class of the built-in package as its type (`process`,
            // `semaphore`, `mailbox`, `mailbox #(T)`) does not find it:
            // Surelog's builtin package is not a scope those compiles look
            // in.  The Return is the ref_var of compileVariable's last arm,
            // over an unparented unsupported_typespec named as written (the
            // class name alone) at the name's token, with the package as
            // vpiInstance in a package (none in a module or $unit); a formal
            // is typed by the same placeholder.  Inside a class body the
            // name resolves (equal already).  UVM
            // `function process uvm_process_guard_base::get_process();`.
            std::string bcN751;
            SourceRange bcR751;
            // § builtinClsGenScopeResolves751v (verifier of pass 751,
            // R11V751_BUILTINGEN_OFF; cases tools/probe/v11u751repro/cases/B
            // gen_ret_process against mf_ret_process, gen_formal_process,
            // gen_if_ret_process) — with the builtin package compiled, a
            // function of a GENERATE block resolves the builtin class (golden
            // class_var over a class_typespec of `process`, formal alike, in
            // both views); under -nobuiltin it is the placeholder as anywhere.
            // A module instantiated in a generate block keeps the law.
            const bool bcGen751v =
                builtins && genScope && lawOn(751, "R11V751_BUILTINGEN_OFF");
            const bool bcRet751 =
                !crossImplicitRet && !lateRv10 && !protoOf && !bcGen751v &&
                (oob || !classScope) &&
                builtinClsTypeName751(retTypeSyn175(sub), sub.getReturnType(),
                                      bcN751, bcR751) &&
                lawOn(751, "R11U751_BUILTINCLSUNSUP_OFF");
            if (bcRet751) {
                lateRv10 = s.MakeRef_var();
                lawTrace(751, "§ builtinClassOutsideClassIsUnsup751", "ret " + fullName);
            }
            // § scopedTypeParamIsUnsup751 (r11u751, R11U751_SCOPEDTPUNSUP_OFF;
            // cases tests/probe/r11u751repro/cases/S) — a type written
            // `C::T`, T a type parameter of class C, is never resolved by
            // Surelog: its class-scope lookup and bindTypedefs_' repair map
            // know typedefs only.  The Return is a class_var (compileVariable's
            // fallback for an unresolved class-scoped name) over an unparented
            // unsupported_typespec named `C::T` spanned over `C::`, with the
            // home package as vpiInstance on an out-of-body definition in a
            // package (none in the class listing, a module, an in-body method).
            // Measured with T defaulting to int, string and a class, in body
            // and out of body, extern listing, package and module, a
            // specialized class.  UVM `function uvm_process_guard::T
            // uvm_process_guard::get_context();`.
            const bool stRet751 =
                !crossImplicitRet && !bcRet751 &&
                scopedTypeParamName751(retTypeSyn175(sub),
                                       protoOf ? protoOf->getReturnType()
                                               : sub.getReturnType(),
                                       bcN751, bcR751) &&
                lawOn(751, "R11U751_SCOPEDTPUNSUP_OFF");
            if (stRet751) {
                lateRv10 = s.MakeClass_var();
                lawTrace(751, "§ scopedTypeParamIsUnsup751", "ret " + fullName);
            }
            auto* rv =
                crossImplicitRet
                    ? (UHDM::variables*)s.MakeRef_var()
                    : lateRv10
                          ? lateRv10
                          : makeReturnVar(
                                s, sub.getReturnType(),
                                implicitRetWrittenSigning70(retTypeSyn175(sub)));
            // § atomVarSignedWritten68, site 3 of 7 — THE ordinary return
            // variable, in-class, out-of-body `extern`, package-homed and
            // module-homed alike (arm a5 cells 12:12 pkf, 21:10 V5::ex_ret,
            // 29:12 selfref; arm a1 f_ret_t / f_mret_t).  The
            // `crossImplicitRet` arm above makes a ref_var and never reaches
            // the atom factory, so it is deliberately not gated.
            clearNamedAtomSigned68(rv, sub.getReturnType());
            rv->VpiFullName(fullName);
            rv->VpiParent(tf);
            // An IMPLICIT return type ("function f;") yields a bare return var:
            // no typespec, no location.
            bool implicitRet = false;
            if (auto* rsyn = retTypeSyn175(sub)) {
                if (rsyn->kind == syntax::SyntaxKind::ImplicitType) {
                    auto& its = rsyn->as<syntax::ImplicitTypeSyntax>();
                    implicitRet = its.dimensions.empty() && !its.signing.valid();
                }
            }
            else {
                implicitRet = true;
            }
            if (implicitRet) {
                ((UHDM::function*)tf)->Return(rv);
            }
            else {
            // Struct-typed returns reference the shared struct typedef
            // (matched by canonical type since the return type may be a
            // distinct alias instance).
            UHDM::typespec* ts = nullptr;
            auto& retCanon = sub.getReturnType().getCanonicalType();
            if (retCanon.kind == SymbolKind::PackedStructType ||
                retCanon.kind == SymbolKind::UnpackedStructType ||
                retCanon.kind == SymbolKind::EnumType) {
                // § retNamedTdWinsOverCanon140 — THE TYPEDEF THE RETURN TYPE
                // ACTUALLY NAMES WINS.  The canonical-type scan below answers
                // "some TypeAlias whose canonical type is this one", and with
                // an ALIAS OF A TYPEDEF (`typedef uvm_sequence_state
                // uvm_sequence_state_enum;`, uvm_object_globals.svh:412) TWO
                // aliases share one canonical enum, so the scan returned
                // whichever `typedefTs` (a pointer-keyed std::map) held first
                // -- the BASE.  Surelog resolves the return type by NAME:
                // `compileTypespec`'s named arm hands back the typespec
                // registered for the datatype the return token spells, so
                // golden's `enum_var uvm_pkg::uvm_sequence_base::
                // get_sequence_state` binds the `uvm_sequence_state_enum`
                // object (Typedef_alias -> the base) and never the base
                // itself.  Look the NAMED alias up first; the canonical scan
                // stays as the fallback for a return type that is not a
                // registered TypeAlias (a $unit duplicate instance, an
                // anonymous enum, an alias whose own object was never
                // listed) -- every one of those keeps its old answer.
                if (auto& rdt140 = sub.getReturnType();
                    rdt140.kind == SymbolKind::TypeAlias) {
                    if (auto it140 = typedefTs.find(&rdt140);
                        it140 != typedefTs.end())
                        ts = it140->second;
                }
                if (!ts)
                    // § tdMapIdOrder608 (v11u608): the first typedef whose canonical type is the return's wins; creation order, not address (LawState.h byId608).
                    for (auto* e608 : byId608(typedefTs, [](const auto& e) { return e.second; }, "R11U608_TDMAPORDER_OFF")) {
                        auto& [sym, tsp] = *e608;
                        if (sym->kind == SymbolKind::TypeAlias &&
                            &sym->as<TypeAliasType>().getCanonicalType() ==
                                &retCanon) {
                            ts = tsp;
                            break;
                        }
                    }
            }
            // A typedef'd VECTOR return gets a fresh NAMED clone (at the
            // typedef site) with a Typedef_alias ref; the return var anchors
            // at the return-type token.
            bool typedefRetClone = false;
            bool retShareTd729 = false;  // § namedElemTdRetSharesTd729
            bool pkgUnitRet9 = false;
            // § unitTdRetVarAtTypeToken245 (below, where the span is set).
            bool unitRet245 = false;
            // A bare typedef return CLONE is instanced at the typedef's home
            // package even inside a CLASS listing, where a method's own
            // typespecs are otherwise uninstanced: the clone belongs to the
            // package compile, not to the class.  Carries the view-matched
            // listing object's own instance.
            UHDM::instance* retCloneInst9 = nullptr;
            if (!ts) {
                auto& rdt = sub.getReturnType();
                // The return alias may be a DISTINCT TypeAlias instance
                // ($unit): match the registered typedef by name+canonical.
                UHDM::typespec* retBase = nullptr;
                const TypeAliasType* retAlias = nullptr;
                if (rdt.kind == SymbolKind::TypeAlias) {
                    retAlias = &rdt.as<TypeAliasType>();
                    if (auto it0 = typedefTs.find(&rdt); it0 != typedefTs.end())
                        retBase = it0->second;
                    else
                        // § tdMapIdOrder608 (v11u608): the first typedef of the return's name and canonical type wins; creation order, not address (LawState.h byId608).
                        for (auto* e608 : byId608(typedefTs, [](const auto& e) { return e.second; }, "R11U608_TDMAPORDER_OFF")) {
                            auto& [sym0, tsp0] = *e608;
                            if (sym0->kind == SymbolKind::TypeAlias &&
                                sym0->name == rdt.name &&
                                &sym0->as<TypeAliasType>().getCanonicalType() ==
                                    &rdt.getCanonicalType()) {
                                retBase = tsp0;
                                retAlias = &sym0->as<TypeAliasType>();
                                break;
                            }
                        }
                }
                // Pkg/$unit typedef returns SHARE the typedef ts (no clone) —
                // EXCEPT a function declared INSIDE the typedef's own package,
                // whose return gets a BARE-named clone with a Typedef_alias
                // ref to the shared ts (jeras_union imm_i_f -> imm_i_t).
                //
                // "INSIDE the package" reaches through CLASSES: a method of a
                // package class (in-body or out-of-body) is compiled in the
                // package too, and Surelog gives its return the same bare
                // clone — SeqDriver's uvm_pkg class methods returning
                // `uvm_reg_data_t`/`uvm_action` are 300+ of them, all bare and
                // all with a per-function object.  Walk the scope chain up
                // through class scopes to the enclosing package.
                bool sameScopePkgFn9 = false;
                const Scope* scrPkgOf9 = nullptr;
                if (retAlias)
                    if (auto scr9 = retAlias->getParentScope()) {
                        pkgUnitRet9 =
                            scr9->asSymbol().kind == SymbolKind::Package;
                        unitRet245 =
                            scr9->asSymbol().kind == SymbolKind::CompilationUnit;
                        scrPkgOf9 = scr9;
                        const Scope* fsc9 = sub.getParentScope();
                        while (fsc9 && fsc9 != scr9 &&
                               (fsc9->asSymbol().kind == SymbolKind::ClassType ||
                                fsc9->asSymbol().kind ==
                                    SymbolKind::GenericClassDef))
                            fsc9 = fsc9->asSymbol().getParentScope();
                        if (pkgUnitRet9 && pkgScope && fsc9 == scr9)
                            sameScopePkgFn9 = true;
                    }
                // The clone is not a logic-typedef privilege: every SCALAR
                // typedef takes it (`typedef bit [63:0] uvm_reg_data_t`,
                // `typedef int uvm_action` — golden names both BARE, with a
                // Typedef_alias back to the qualified listing object).  Only
                // the aggregate kinds (struct/enum/array/class) keep sharing
                // the typedef object.
                bool scalarRetBase9 =
                    retBase && (retBase->UhdmType() == UHDM::uhdmlogic_typespec ||
                                retBase->UhdmType() == UHDM::uhdmbit_typespec ||
                                retBase->UhdmType() == UHDM::uhdmint_typespec ||
                                retBase->UhdmType() ==
                                    UHDM::uhdminteger_typespec ||
                                retBase->UhdmType() == UHDM::uhdmbyte_typespec ||
                                retBase->UhdmType() ==
                                    UHDM::uhdmshort_int_typespec ||
                                retBase->UhdmType() ==
                                    UHDM::uhdmlong_int_typespec);
                if (retBase && sameScopePkgFn9 && scalarRetBase9) {
                    const syntax::SyntaxNode* targetSyn9 = nullptr;
                    if (auto asyn9 = retAlias->getSyntax())
                        if (asyn9->kind ==
                            syntax::SyntaxKind::TypedefDeclaration)
                            targetSyn9 =
                                asyn9->as<syntax::TypedefDeclarationSyntax>()
                                    .type;
                    bypassTypedefShare = true;
                    // The DEF-view return clone stays SYMBOLIC; the TOP-view
                    // one FOLDS (Surelog re-elaborates it) — jeras_union
                    // imm_*_f.  § pkgTdRangeViewFold18 generalises "TOP view"
                    // from `pkgTopEmit` (which is already cleared by the time
                    // the package's CLASSES are emitted, so their methods'
                    // return clones stayed symbolic) to the whole view.
                    tfContext = pkgTdOwnDefView(*retAlias);
                    bool savedNb9 = tdCloneRefNoBind18;
                    tdCloneRefNoBind18 = true;  // § pkgTdCloneRefNoBind18
                    tfTypeScope = sub.getParentScope();
                    ts = makeTypespec(*sub.returnValVar, targetSyn9);
                    tdCloneRefNoBind18 = savedNb9;
                    // The return clone's alias binds the pkg LISTING object of
                    // its own view: the def listing for the def fn, the
                    // top/module listing for the elab fn (Surelog; the fresh
                    // per-function twin belongs to the BODY-local clone, not
                    // the return) — jeras_union imm_i_f.
                    UHDM::typespec* rtw9 = retBase;
                    // § pkgTdRangeViewFold18: "the elaborated view" is every
                    // view but the typedef's home package DEF listing — the
                    // package's own class methods seen from the ELAB view
                    // included, where `pkgTopEmit` is already cleared.
                    if (!pkgTdOwnDefView(*retAlias))
                        if (auto tt9 = pkgTopTypedefTs.find(
                                (const void*)retAlias);
                            tt9 != pkgTopTypedefTs.end() && tt9->second)
                            rtw9 = tt9->second;
                    tfTypeScope = nullptr;
                    tfContext = false;
                    bypassTypedefShare = false;
                    ts->VpiName(rdt.name);
                    auto* art9 = s.MakeRef_typespec();
                    art9->VpiFullName(std::string(rdt.name));
                    art9->VpiParent(ts);
                    art9->Actual_typespec(rtw9);
                    ts->Typedef_alias(art9);
                    // View-matched at the typedef's HOME package: the def
                    // listing's clone names the def copy, everything the
                    // ELABORATED pass mints (including the class's own method
                    // listing, where `tsInst` is deliberately null) names the
                    // top copy.  `pkgEmitTopView` — not `pkgTopEmit`, which is
                    // already cleared by the time the classes are emitted.
                    if (scrPkgOf9) {
                        const Symbol* hpk9 = &scrPkgOf9->asSymbol();
                        auto& hmap9 = pkgEmitTopView ? pkgTopMap : pkgDefMap;
                        if (auto hit9 = hmap9.find((const void*)hpk9);
                            hit9 != hmap9.end())
                            retCloneInst9 = (UHDM::instance*)hit9->second;
                    }
                    typedefRetClone = true;
                }
                else if (retBase && pkgUnitRet9) {
                    ts = retBase;
                }
                // § namedElemTdRetSharesTd729 (r11u729,
                // R11U729_RETSHARETD_OFF; rows ParamUnpacked2DDefault,
                // param_2d_unpacked_default_map) — A FUNCTION RETURNING A
                // MODULE TYPEDEF WRITTEN AS PACKED DIMENSIONS OVER ANOTHER
                // TYPEDEF (`typedef ent_t [N:0] map_t; function map_t f`)
                // BINDS THE TYPEDEF ITSELF, not § modTdRetCloneSymbolic20's
                // alias clone: Surelog's typedef arm of
                // compileDatastructureTypespec returns a TypeDef's own
                // typespec once it is set, and only the SimpleType arm (a
                // keyword vector) clones (CompileType.cpp).  Golden r11u729
                // M m01 (one dimension), m02 (two), m03 (a scalar element),
                // m04 (an element typedef over a typedef), m09 (a symbolic
                // bound), against K k02 `typedef logic [15:0][3:0] map_t`,
                // which keeps the clone.
                else if (retBase && retAlias &&
                         retBase->UhdmType() == UHDM::uhdmlogic_typespec &&
                         [&]() {
                             const Type* t729 = &retAlias->targetType.getType();
                             if (t729->kind != SymbolKind::PackedArrayType)
                                 return false;
                             while (t729->kind == SymbolKind::PackedArrayType)
                                 t729 = &t729->as<PackedArrayType>().elementType;
                             auto* sc729 = retAlias->getParentScope();
                             return t729->kind == SymbolKind::TypeAlias && sc729 &&
                                    sc729->asSymbol().kind == SymbolKind::InstanceBody;
                         }() &&
                         lawOn(729, "R11U729_RETSHARETD_OFF")) {
                    ts = retBase;
                    retShareTd729 = true;
                    lawTrace(729, "§ namedElemTdRetSharesTd729", std::string(rdt.name));
                }
                else if (retBase &&
                         retBase->UhdmType() == UHDM::uhdmlogic_typespec) {
                    const syntax::SyntaxNode* targetSyn = nullptr;
                    if (auto asyn = retAlias->getSyntax())
                        if (asyn->kind == syntax::SyntaxKind::TypedefDeclaration)
                            targetSyn =
                                asyn->as<syntax::TypedefDeclarationSyntax>().type;
                    bypassTypedefShare = true;
                    // § modTdRetCloneSymbolic20 (r10earl20) — the return
                    // clone of a MODULE-LOCAL scalar typedef keeps the
                    // typedef's range SYMBOLIC, the same way the package
                    // branch above does for its own def view.  Without
                    // tfContext the clone is built under the module rule and
                    // folds the bound, so `typedef logic [4:0][4:0][W-1:0]
                    // box_t;` reads back `[63:0]` where golden keeps the
                    // `W-1` operation.  pz20.sv is the two-line witness and
                    // bisects to the same field chain as the corpus head:
                    // cont_assign > func_call > function > Return logic_var >
                    // ref_typespec > logic_typespec 'box_t' > Ranges[2] >
                    // Left_expr.  Corpus: def:work@prim_keccak :24:28.
                    bool savedTf20 = tfContext;
                    tfContext = true;
                    ts = makeTypespec(*sub.returnValVar, targetSyn);
                    tfContext = savedTf20;
                    bypassTypedefShare = false;
                    // Pkg typedefs qualify the clone name (P::S).
                    std::string qn9(rdt.name);
                    if (auto scq9 = retAlias->getParentScope();
                        scq9 &&
                        scq9->asSymbol().kind == SymbolKind::Package)
                        qn9 = std::string(scq9->asSymbol().name) + "::" + qn9;
                    ts->VpiName(qn9);
                    auto* art = s.MakeRef_typespec();
                    art->VpiFullName(qn9);
                    art->VpiParent(ts);
                    art->Actual_typespec(retBase);
                    ((UHDM::logic_typespec*)ts)->Typedef_alias(art);
                    typedefRetClone = true;
                }
                else if (retBase &&
                         retBase->UhdmType() == UHDM::uhdmarray_typespec &&
                         retAlias) {
                    // An UNPACKED-ARRAY typedef return gets its OWN
                    // array_typespec twin — same shape as the module listing
                    // but BARE-scoped inner refs — carrying a Typedef_alias
                    // back to the listed object (Surelog; ArrayExprFuncArg,
                    // DefaultPattern*).
                    // § queueRetTwinDynShape191 (r11u191, R11U191_QUEUERANGE_OFF)
                    // — buildUnpackedArrayTypedefTs reads its alias through
                    // `as<FixedSizeUnpackedArrayType>()`, but this branch is
                    // taken for EVERY array_typespec return, so a QUEUE (or
                    // dynamic / associative) typedef return (uvm_misc.svh 642
                    // `typedef TYPE types_t[$];` returned by `find_all`) had
                    // its `range` read out of a QueueType: `left` = maxBound,
                    // `right` = the four padding bytes after it — arena
                    // garbage, the UVM `UINT:<n>` value coin (r11u190
                    // section 8, N9).  The twin of a dynamic container takes
                    // the listing's own shape instead
                    // (buildDynContainerTypedefTs: `UINT:0 .. STRING:$` at
                    // the `$` token for a queue; Surelog's typedef path stops
                    // at compileTypespec).  The twin is in the weakly
                    // referenced tail, so only the bytes move (grid
                    // tools/probe/r11u191dec/cases/Q).
                    // § clsTdClassElemRetSharesListing234 (r11u234, map 15
                    // N0232 on uvm_report_message_element_container's
                    // `typedef uvm_report_message_element_base
                    // queue_of_element[$]; virtual function queue_of_element
                    // get_elements();`) — a CLASS-scope container typedef whose
                    // element is written as a class handle is returned as the
                    // typedef's own listing object: compileTypespec resolves the
                    // name through the class's TypeDef and breaks with its
                    // typespec (CompileType.cpp compileDatastructureTypespec),
                    // no twin and no alias (golden: the ref_var's ref_typespec
                    // -> array_typespec queue_of_element 28180:11-28180:62 with
                    // its range, where ours hung a twin with a Typedef_alias,
                    // five records golden lacks; grid cases/Q q01 q03 q04 q08
                    // q09, GQ gq02 gq04 gq05, q05 the package-scope typedef
                    // keeping its twin).  An element written as a TYPE
                    // PARAMETER of the class keeps the twin (§ queueTwinKeeps
                    // Elem204v's cells), and one written as a typedef name is
                    // declined (gq01).  Decided before any twin is built.
                    // Switch R11U234_CLSTDRET_OFF.
                    bool shared234 = false;
                    if (retAlias->getParentScope() &&
                        retAlias->getParentScope()->asSymbol().kind == SymbolKind::ClassType &&
                        lawOn(234, "R11U234_CLSTDRET_OFF")) {
                        const Type* el234 = &retAlias->targetType.getType();
                        for (int g234 = 0; g234 < 8; g234++) {
                            auto& c234 = el234->getCanonicalType();
                            if (c234.kind == SymbolKind::QueueType)
                                el234 = &c234.as<QueueType>().elementType;
                            else if (c234.kind == SymbolKind::DynamicArrayType)
                                el234 = &c234.as<DynamicArrayType>().elementType;
                            else if (c234.kind == SymbolKind::AssociativeArrayType)
                                el234 = &c234.as<AssociativeArrayType>().elementType;
                            else if (c234.kind == SymbolKind::FixedSizeUnpackedArrayType)
                                el234 = &c234.as<FixedSizeUnpackedArrayType>().elementType;
                            else
                                break;
                        }
                        const syntax::SyntaxNode* ws234 = nullptr;
                        if (auto asyn = retAlias->getSyntax();
                            asyn && asyn->kind == syntax::SyntaxKind::TypedefDeclaration)
                            ws234 = asyn->as<syntax::TypedefDeclarationSyntax>().type;
                        bool tpEl234 = false;
                        if (ws234 && ws234->kind == syntax::SyntaxKind::NamedType)
                            if (auto& wn234 = *ws234->as<syntax::NamedTypeSyntax>().name;
                                wn234.kind == syntax::SyntaxKind::IdentifierName)
                                if (auto* ls234 = retAlias->getParentScope()->lookupName(
                                        wn234.as<syntax::IdentifierNameSyntax>()
                                            .identifier.valueText());
                                    ls234 && (ls234->kind == SymbolKind::TypeParameter ||
                                              ls234->kind == SymbolKind::TypeAlias))
                                    tpEl234 = true;  // a type parameter, or a typedef
                                                     // (grid GQ gq01: our listing
                                                     // lacks that element; declined)
                        if (el234->getCanonicalType().kind == SymbolKind::ClassType &&
                            ws234 && ws234->kind == syntax::SyntaxKind::NamedType && !tpEl234)
                            shared234 = true;
                    }
                    if (shared234) {
                        ts = retBase;
                        typedefRetClone = true;
                        lawTrace(234, "clsTdClassElemRetSharesListing234", std::string(rdt.name));
                    }
                    else {
                    UHDM::array_typespec* cl9 = nullptr;
                    if (retAlias->targetType.getType().getCanonicalType().kind !=
                            SymbolKind::FixedSizeUnpackedArrayType &&
                        r191TF("R11U191_QUEUERANGE_OFF")) {
                        const syntax::SyntaxNode* tsyn191 = nullptr;
                        if (auto asyn = retAlias->getSyntax())
                            if (asyn->kind == syntax::SyntaxKind::TypedefDeclaration)
                                tsyn191 =
                                    asyn->as<syntax::TypedefDeclarationSyntax>().type;
                        if (auto* d191 = buildDynContainerTypedefTs(*retAlias, tsyn191);
                            d191 && d191->UhdmType() == UHDM::uhdmarray_typespec) {
                            tr191TF("queueRetTwinDynShape191");
                            cl9 = (UHDM::array_typespec*)d191;
                        }
                    }
                    // § queueTwinKeepsElem204v (r11u204, R11V204_QTWINELEM_OFF;
                    // refines § queueRetTwinDynShape191) — the listing's
                    // dynamic-container shape carries no element typespec,
                    // where golden's return twin keeps the element's (golden
                    // cases/V191 qr3: `typedef e_t eq_t[$]` returned by a
                    // class method, the enum_typespec under the twin); the
                    // clone form's element (pristine's: its element read is
                    // sound, only its range read the queue as a fixed array)
                    // is carried over.
                    // A queue of a class TYPE PARAMETER (`typedef T tq_t[$]`,
                    // uvm_misc.svh 642 `typedef TYPE types_t[$]`) keeps no
                    // element in golden (cases/V191 qr2: no `<in>tq_t` record;
                    // the UVM rows' `types_t` twin likewise): not carried.
                    bool tpElem204 = false;
                    if (auto asyn = retAlias->getSyntax();
                        asyn && asyn->kind == syntax::SyntaxKind::TypedefDeclaration) {
                        const syntax::SyntaxNode* tsyn = asyn->as<syntax::TypedefDeclarationSyntax>().type;
                        if (tsyn && tsyn->kind == syntax::SyntaxKind::NamedType)
                            if (auto* sc204 = retAlias->getParentScope()) {
                                std::string nm204 =
                                    tsyn->as<syntax::NamedTypeSyntax>().name->toString();
                                while (!nm204.empty() && isspace((unsigned char)nm204.front()))
                                    nm204.erase(nm204.begin());
                                while (!nm204.empty() && isspace((unsigned char)nm204.back()))
                                    nm204.pop_back();
                                // (in a class specialization the name finds the
                                // type parameter's own alias, declared by a
                                // TypeAssignment of the parameter port list)
                                if (auto* ls204 = sc204->lookupName(nm204);
                                    ls204 && (ls204->kind == SymbolKind::TypeParameter ||
                                              (ls204->kind == SymbolKind::TypeAlias &&
                                               ls204->getSyntax() &&
                                               ls204->getSyntax()->kind ==
                                                   syntax::SyntaxKind::TypeAssignment)))
                                    tpElem204 = true;
                            }
                    }
                    if (cl9 && !cl9->Elem_typespec() && !tpElem204 &&
                        fixOn(204, "R11V204_QTWINELEM_OFF")) {
                        auto* cf204 = buildUnpackedArrayTypedefTs(
                            *retAlias, std::string(rdt.name), /*cloneForm=*/true);
                        // only a non-aggregate element: the clone form's struct
                        // element (a bare-scoped named clone) does not match
                        // golden's (cases/V191 qr3 pq_t / uq_t, r11u196repro
                        // V191/qr01: records golden lacks), so it is left out
                        auto* er204 = cf204 ? cf204->Elem_typespec() : nullptr;
                        if (auto* ea204 = er204 ? er204->Actual_typespec() : nullptr;
                            ea204 && (ea204->UhdmType() == UHDM::uhdmstruct_typespec ||
                                      ea204->UhdmType() == UHDM::uhdmunion_typespec))
                            er204 = nullptr;
                        if (er204) {
                            er204->VpiParent(cl9);
                            cl9->Elem_typespec(er204);
                            cf204->Elem_typespec(nullptr);
                            lawTrace(204, "queueTwinKeepsElem204v", std::string(rdt.name));
                        }
                    }
                    // § multiDimTdRetTwin733 (r11u733, R11U733_RETTWIN406_OFF;
                    // golden tools/probe/r11u733repro/cases/A a01 against
                    // a03) — the return twin of a MODULE-body typedef with
                    // two or more written unpacked dimensions has the
                    // listing's unitAssocTdMultiDim406 shape: it spans
                    // through the FIRST dimension's `]` and carries one range
                    // per written dimension (golden a01 `t_t [1][4]`: 2:11 to
                    // 2:31, two ranges, the int element), where the base
                    // spanned through the last `]` with the outer range only.
                    // A package, `$unit` or class typedef is not measured and
                    // keeps the base's twin.
                    bool twin733 = false;
                    if (!cl9 && retAlias->getParentScope() &&
                        retAlias->getParentScope()->asSymbol().kind ==
                            SymbolKind::InstanceBody &&
                        multiDimTdShape406(*retAlias) &&
                        lawOn(406, "R11U406_TDMULTIDIM_OFF") &&
                        lawOn(733, "R11U733_RETTWIN406_OFF") &&
                        // § unpTdCloneShape733v — keyword element, plain
                        // dimensions (T t05 / t02, X x07)
                        (unpTdCloneShape733v(*retAlias) ||
                         !fixOn(733, "R11V733_CLONESHAPE_OFF"))) {
                        g406MultiDim = true;
                        twin733 = true;
                    }
                    if (!cl9)
                        cl9 = buildUnpackedArrayTypedefTs(
                            *retAlias, std::string(rdt.name), /*cloneForm=*/true);
                    if (twin733) {
                        g406MultiDim = false;
                        lawTrace(733, "§ multiDimTdRetTwin733", std::string(rdt.name));
                    }
                    cl9->VpiName(rdt.name);
                    // § dynTdRetTwinNoAlias251 (r11u251, R11U251_RETTWINALIAS_OFF;
                    // cases tools/probe/r11u251repro/cases/RT, SimpleUVM
                    // #202914 uvm_misc.svh 642 `typedef TYPE types_t[$]`
                    // returned by uvm_utils::find_all) — the return twin of a
                    // dynamic-container class typedef whose element is a
                    // class TYPE PARAMETER carries no typedef alias in golden
                    // (RT r01, r02, r07, r08: the twin's first child is its
                    // range); ours aliased it to the listing.  Other elements
                    // are not measured (their cases are stage 1) and keep it.
                    bool noAlias251 = tpElem204 && cl9 &&
                                      retAlias->targetType.getType()
                                              .getCanonicalType()
                                              .kind != SymbolKind::FixedSizeUnpackedArrayType &&
                                      lawOn(251, "R11U251_RETTWINALIAS_OFF");
                    if (noAlias251)
                        lawTrace(251, "dynTdRetTwinNoAlias251", std::string(rdt.name));
                    else {
                    auto* art = s.MakeRef_typespec();
                    art->VpiFullName(std::string(rdt.name));
                    art->VpiParent(cl9);
                    art->Actual_typespec(retBase);
                    cl9->Typedef_alias(art);
                    }
                    ts = cl9;
                    typedefRetClone = true;
                    }
                }
            }
            // A CLASS-HANDLE return: a class_typespec at the return-type
            // token, linked to the class_defn (Surelog).  ~~ANONYMOUS.~~
            // **STRUCK BY r10uvm156 IN ITS BLANKET FORM** — golden leaves this
            // object bare only when Surelog's `design->getClassDefinition`
            // fallback claims it, i.e. when the returned class's HOME DESIGN
            // COMPONENT is the declaring scope's; everywhere else it carries
            // the WRITTEN type name (§ classHandleRetTsNameUnlessSameHomeComponent156,
            // UhdmExporter.h).  Do not carry the superseded wording forward.
            // § classTdRetSharesTypedefTs200 (r11u200, the UVM rows' first
            // structural record: `function uvm_event_pool get_event_pool()`,
            // uvm_transaction.svh 520) — a return written as a TYPEDEF NAME of
            // a class (a specialization or the bare class) binds that
            // typedef's own listed class_typespec, exactly as a class
            // property of the same type already does (golden
            // `uvm_pkg::uvm_event_pool` at uvm_pool.svh 344:9-344:31; ours an
            // anonymous class_typespec at the return token): Surelog's
            // compileVariable reaches the typedef's DataType and hands back
            // its typespec (CompileType.cpp compileVariable, the
            // `getSimpleVarFromTypespec` / named-typespec arm).  Grid
            // tools/probe/r11u200dec/cases/T.  Switch R11U200_CLASSTDRET_OFF.
            bool classTdRet200 = false;
            bool scopedRet283 = false;  // § scopedClassRetQualSpan283
            // § classScopeTdRetBuildsOwner206 (r11u206, v11u202's V4;
            // R11U206_CLSCOPETDRET_OFF) — a return written as ANOTHER
            // class's typedef (`function K::q_t f();`, `extern function
            // K::q_t f();` and its out-of-body `function K::q_t D::f()`, a
            // return split across lines) binds that typedef's listed
            // class_typespec too (golden `q_t` 7:13-7:14 parented at
            // class_defn K, cases TR r01-r03 / v11u202repro TR q02): the
            // owning class's typedefs were simply not built yet when this
            // class's methods were emitted (classes are emitted in name
            // order, `D` before `K`), so the law's `typedefTs` test missed
            // and an anonymous class_typespec was minted at the return
            // token.  The on-demand build every other class-nested typedef
            // reader already makes (§ classPropElemTsFollowsScalarTd9,
            // fwWinnerTs98: a package- or class-nested owning class only).
            if (!ts && sub.returnValVar &&
                sub.getReturnType().kind == SymbolKind::TypeAlias &&
                sub.getReturnType().getCanonicalType().kind == SymbolKind::ClassType &&
                !typedefTs.count(&sub.getReturnType()) &&
                // § landingSwitchReach219: R11U219_LANDING202_OFF drops the
                // bind of § classTdRetSharesTypedefTs200 below and keeps this
                // on-demand owner build of pass 206 (R11U202_OFF, R11U200_OFF
                // and R11U200_CLASSTDRET_OFF keep dropping both).
                ((lawOn(200, 202, "R11U200_CLASSTDRET_OFF") && !landingOff(202)) ||
                 (landingOff(202) && !envSet("R11U200_OFF") &&
                  !envSet("R11U202_OFF") &&
                  !envSet("R11U200_CLASSTDRET_OFF"))) &&
                lawOn(206, "R11U206_CLSCOPETDRET_OFF"))
                if (auto* osc206 = sub.getReturnType().getParentScope();
                    osc206 && osc206->asSymbol().kind == SymbolKind::ClassType &&
                    osc206 != sub.getParentScope()) {
                    auto& ocl206 = osc206->asSymbol().as<ClassType>();
                    if (auto* opsc206 = ocl206.getParentScope();
                        opsc206 && (opsc206->asSymbol().kind == SymbolKind::Package ||
                                    opsc206->asSymbol().kind == SymbolKind::ClassType)) {
                        // traced on EVERY on-demand build (the build alone
                        // can move bytes: the typedef objects are minted
                        // earlier), the bound flag naming whether the law
                        // below can then bind.
                        buildClassTypedefTs(ocl206, std::string(ocl206.name));
                        lawTrace(206, "classScopeTdRetBuildsOwner206",
                                 std::string(sub.name) +
                                     (typedefTs.count(&sub.getReturnType())
                                          ? " bound"
                                          : " unbound"));
                    }
                }
            if (!ts && sub.returnValVar &&
                sub.getReturnType().kind == SymbolKind::TypeAlias &&
                sub.getReturnType().getCanonicalType().kind == SymbolKind::ClassType &&
                (typedefTs.count(&sub.getReturnType()) ||
                 pkgTopTypedefTs.count((const void*)&sub.getReturnType())) &&
                (lawOn(200, 202, "R11U200_CLASSTDRET_OFF") && !landingOff(202))) {
                if (auto* tts200 = makeTypespec(*sub.returnValVar, retTypeSyn175(sub));
                    tts200 && tts200->UhdmType() == UHDM::uhdmclass_typespec &&
                    !tts200->VpiName().empty()) {
                    ts = tts200;
                    classTdRet200 = true;
                    lawTrace(200, "classTdRetSharesTypedefTs200", std::string(sub.name));
                }
            }
            if (!ts) {
                auto& rct9 = sub.getReturnType().getCanonicalType();
                if (rct9.kind == SymbolKind::ClassType) {
                    auto* cts9 = s.MakeClass_typespec();
                    if (auto cit9 = classDefnMap.find(&rct9); cit9 != classDefnMap.end())
                        cts9->Class_defn(cit9->second);
                    // ...and when the returned class is declared LATER in the
                    // package than the method (uvm_object::get_type @10873
                    // returns uvm_object_wrapper @12313), its class_defn does
                    // not exist yet: defer the link like every other forward
                    // class reference instead of leaving it null.
                    else
                        pendingClassTsLink.push_back({cts9, &rct9});
                    if (auto* rsyn9 = retTypeSyn175(sub)) {
                        setLoc(cts9, rsyn9->sourceRange());
                        // § scopedClassRetQualSpan283 (r11u283, the probe
                        // residue r10uvm56repro/v3_hierpath and
                        // r10v150repro/v150_f1) — a return written as a
                        // SCOPED class (`function automatic fp1::LL h2();`)
                        // is located at its scope prefix `fp1::`, the
                        // Class_scope node CompileType's class_scope arm
                        // populates the typespec from (golden v150 9:22-9:27,
                        // ours the whole 9:22-9:29), the rule TypeEmit's
                        // scoped class reference already follows for
                        // declarations.  Switch R11U283_SCOPEDRET_OFF.
                        if (auto* nt283 = rsyn9->as_if<syntax::NamedTypeSyntax>())
                            if (auto* sn283 = nt283->name->as_if<syntax::ScopedNameSyntax>();
                                sn283 && sn283->separator.range().end() !=
                                             SourceLocation::NoLocation &&
                                lawOn(283, "R11U283_SCOPEDRET_OFF")) {
                                setLoc(cts9, SourceRange(sn283->left->sourceRange().start(),
                                                         sn283->separator.range().end()));
                                scopedRet283 = true;
                                lawTrace(283, "SCOPEDRET", std::string(sub.name));
                            }
                    }
                    // § classHandleRetTsNameUnlessSameHomeComponent156 —
                    // the class-handle return is anonymous ONLY when Surelog's
                    // `design->getClassDefinition` fallback claims it, i.e.
                    // when the returned class's home design component is the
                    // declaring scope's.  Everywhere else golden carries the
                    // WRITTEN type name.  Law, Surelog citations and the three
                    // fences: UhdmExporter.h.
                    if (auto rn156 = classHandleRetTsName156(sub, rct9);
                        !rn156.empty())
                        cts9->VpiName(rn156);
                    // § classTpTsResolvedNameEverySite87 — the RETURN site.
                    // `function REQ last_req(...)` in `uvm_sequencer_param_base`
                    // (and `get_current_item` / `last_rsp`): golden's return
                    // typespec is the class-scope type-parameter GROUP object,
                    // NAMED `rsp_type`, not the anonymous mint above.  The
                    // anonymity of a class-handle return is otherwise the
                    // SAME-HOME-COMPONENT half of § 156 (SeqDriver golden: 855
                    // anonymous return typespecs against 106 named ones), and
                    // is untouched — this fires only for a return written as one
                    // of the enclosing class's own type parameters whose group
                    // has a winning typedef.  Arm a2 `c_sites::m_ret`.
                    if (sub.returnValVar) {
                        if (auto gnR87 = classTpGroupDeclName87(
                                *sub.returnValVar, retTypeSyn175(sub));
                            !gnR87.empty()) {
                            cts9->VpiName(gnR87);
                            tpGroupTs87.insert(cts9);
                            // § tpGroupOneSpan234 — the RETURN holder.
                            noteTpGroupMember234(cts9, *sub.returnValVar,
                                                 retTypeSyn175(sub));
                        }
                        // § classTpDefaultTsAtUse180 — the RETURN site (law at
                        // TypeEmit.cpp).
                        else
                            noteTpUse180(cts9, *sub.returnValVar,
                                         retTypeSyn175(sub));
                    }
                    ts = cts9;
                }
            }
            if (!ts) {
                // § pkgTdRangeViewFold18: a return typed by a PACKAGE typedef
                // inherits the TYPEDEF's range, so it follows the view law
                // rather than the blanket tf rule (a return that writes its
                // own range keeps the symbolic tree in every view).
                tfContext = true;
                bool savedNb18 = tdCloneRefNoBind18;
                if (auto* rta18 = pkgHomedTdAlias18(sub.getReturnType())) {
                    tfContext = pkgTdOwnDefView(*rta18);
                    tdCloneRefNoBind18 = true;  // § pkgTdCloneRefNoBind18
                }
                tfTypeScope = pkgScope ? sub.getParentScope() : nullptr;
                ts = makeTypespec(*sub.returnValVar, retTypeSyn175(sub));
                tdCloneRefNoBind18 = savedNb18;
                tfTypeScope = nullptr;
                tfContext = false;
            }
            // The ELABORATED package view's functions bind THAT view's typedef
            // listing object (rp32 enc32's op32_t return), not the def-listing
            // one the shared lookup returns. Only fires when `ts` IS the def
            // listing object — a freshly minted return clone is left alone.
            // § pkgTdRangeViewFold18 widens "the elaborated package view" to
            // EVERY view but the typedef's home package DEF listing: a MODULE
            // that imports the package lists the function too, and its return
            // shares the folded listing there as well (t28 mod28/free28).
            if (ts)
                for (auto& [sym0, tsp0] : typedefTs)
                    if (tsp0 == ts) {
                        bool fold18 = pkgTopEmit;
                        if (sym0->kind == SymbolKind::TypeAlias)
                            if (auto* hta18 = pkgHomedTdAlias18(
                                    sym0->as<TypeAliasType>()))
                                fold18 = !pkgTdOwnDefView(*hta18);
                        if (!fold18)
                            break;
                        if (auto t0 = pkgTopTypedefTs.find((const void*)sym0);
                            t0 != pkgTopTypedefTs.end() && t0->second)
                            ts = t0->second;
                        break;
                    }
            // A packed-array-of-enum return is a packed_array_var (range +
            // enum_var element) rather than a flat logic_var.
            // § structElemLocalVar687: a struct element of the return too
            // § pkgSubVarBoundCopy705: a bound § pkgSubOwnBoundRef705 wrote
            // lifts the abstention (golden pb/b05, b25).
            const bool route687 = !pkgOpBound687(ts, sub.getParentScope()) ||
                                  (pkgSubBoundTs705(ts) &&
                                   lawOn(705, "R11U705_PKGSUBVARBOUND_OFF"));
            if (auto* pav = makeEnumArrayVar(ts, fullName, tf,
                                             route687 ? &sub.getReturnType() : nullptr,
                                             route687 ? retTypeSyn175(sub) : nullptr))
                rv = pav;
            // § tpRetOobRefVar424, the DEFINITION half — the out-of-body
            // definition `function C::T C::f()` compiles its return through
            // the class_var branch with the scoped name UNRESOLVED: golden an
            // unsupported_typespec named `C::T` over the written name, ours
            // the bound type's own typespec.  Switch R11U424_TPRETOOB_OFF.
            UHDM::typespec* oobTpUt424 = nullptr;
            SourceRange oobTpRange424;
            if (!protoOf && rv && rv->UhdmType() == UHDM::uhdmclass_var &&
                typeParamVarIsRefVar58(sub.getReturnType()) &&
                lawOn(424, "R11U424_TPRETOOB_OFF"))
                if (auto* rs424 = retTypeSyn175(sub);
                    rs424 && rs424->kind == syntax::SyntaxKind::NamedType)
                    if (const syntax::NameSyntax* qn424 =
                            rs424->as<syntax::NamedTypeSyntax>().name;
                        qn424 && qn424->kind == syntax::SyntaxKind::ScopedName) {
                        auto* ut424 = s.MakeUnsupported_typespec();
                        ut424->VpiName(std::string(rawText(qn424->sourceRange())));
                        // Surelog locates it at the class scope `C::`: the
                        // span ends where the type's own name begins.
                        auto& sn424 = qn424->as<syntax::ScopedNameSyntax>();
                        setLoc(ut424, SourceRange(qn424->sourceRange().start(),
                                                  sn424.right->sourceRange().start()));
                        ts = ut424;
                        oobTpUt424 = ut424;
                        oobTpRange424 = qn424->sourceRange();
                        lawTrace(424, "tpRetOobRefVar424", fullName + " def");
                    }
            auto* rt = s.MakeRef_typespec();
            rt->VpiFullName(fullName);
            rt->VpiParent(rv);
            rt->Actual_typespec(ts);
            // § tpRetBindsDefault535 — a function RETURN type written as the
            // bare name of a module / interface TYPE PARAMETER binds the type
            // parameter's DEFAULT object itself: compileTypespec resolves the
            // name to the parameter and hands back its typespec
            // (CompileType.cpp:2108-2133 with no ranges written), so golden's
            // return variable reads `logic [W-1:0]` at the default's span
            // (cases/tpf f02 1:33-1:44, cases/tpc c05), where ours minted a
            // range-less logic_typespec at the return-type token — a 1-bit
            // function result to uhdm2rtlil (iface_method_call_type_param_inst).
            // The shared object is not re-stamped.  A class type parameter
            // (§ 183/§ 298's objects) and a generate-scope function abstain.
            bool tpRet535 = false;
            UHDM::typespec* tsLoc535 = ts;  // the return variable keeps the token's span
            if (!protoOf && ts && sub.getReturnType().kind == SymbolKind::TypeAlias &&
                (ts->UhdmType() == UHDM::uhdmlogic_typespec ||
                 ts->UhdmType() == UHDM::uhdmbit_typespec))
                if (auto* rs535 = retTypeSyn175(sub);
                    rs535 && rs535->kind == syntax::SyntaxKind::NamedType &&
                    rs535->as<syntax::NamedTypeSyntax>().name->kind ==
                        syntax::SyntaxKind::IdentifierName)
                    if (auto* tp535 =
                            typeParamOfAlias(sub.getReturnType().as<TypeAliasType>());
                        tp535 && tp535->getParentScope() &&
                        tp535->getParentScope()->asSymbol().kind ==
                            SymbolKind::InstanceBody &&
                        sub.getParentScope() == tp535->getParentScope())
                        if (auto it535 = typeParamDefaultTs.find(
                                {(const void*)&tp535->getParentScope()
                                     ->asSymbol()
                                     .as<InstanceBodySymbol>()
                                     .getDefinition(),
                                 std::string(tp535->name)});
                            it535 != typeParamDefaultTs.end() && it535->second &&
                            lawOn(535, "R11U535_TPRETDFLT_OFF")) {
                            ts = it535->second;
                            rt->Actual_typespec(ts);
                            tpRet535 = true;
                            lawTrace(535, "§ tpRetBindsDefault535", fullName);
                        }
            // § retPkgQualTdNoAlias196 (r11u196, R11U196_RETQUALTD_OFF;
            // func_typename_ret's `name(2)`) — a return type WRITTEN
            // package-qualified (`function automatic P::S func2;`) keeps the
            // package's own typedef object: compileTypespec's paPackage_scope
            // arm resolves `P::S` to the package DataType and hands back its
            // typespec, so the bare aliased copy LAW S makes for a return
            // (§ lawS's r6 cell: an UNQUALIFIED return) is not made here
            // (golden grid tests/probe/r11u196repro/cases/FR f01: `P::S`
            // 4:13-4:24 with no vpiTypedefAlias, where ours wrote `S` ->
            // `P::S`; an imported `B` return keeps `B` -> `P::B`, f02).  The
            // marker set is LAW S's skip, as § dpiListingIoRt33's is.
            if (ts && sub.getReturnType().kind == SymbolKind::TypeAlias &&
                lawOn(196, "R11U196_RETQUALTD_OFF"))
                if (auto* rs196 = retTypeSyn175(sub);
                    rs196 && rs196->kind == syntax::SyntaxKind::NamedType)
                    if (const syntax::NameSyntax* qn196 =
                            rs196->as<syntax::NamedTypeSyntax>().name;
                        qn196 && qn196->kind == syntax::SyntaxKind::ScopedName) {
                        auto& sn196 = qn196->as<syntax::ScopedNameSyntax>();
                        std::string_view pk196;
                        if (sn196.left->kind == syntax::SyntaxKind::IdentifierName)
                            pk196 = sn196.left->as<syntax::IdentifierNameSyntax>()
                                        .identifier.valueText();
                        auto* ps196 = sub.getReturnType().getParentScope();
                        if (sn196.separator.kind == parsing::TokenKind::DoubleColon &&
                            !pk196.empty() && comp.getPackage(pk196) && ps196 &&
                            &ps196->asSymbol() == comp.getPackage(pk196)) {
                            noteQualTdRt196(rt);
                            lawTrace(196, "retPkgQualTdNoAlias196",
                                     std::string(pk196) + "::" +
                                         std::string(sub.getReturnType().name));
                        }
                    }
            // A CLASS scope is not a vpiInstance (Surelog leaves method
            // typespecs uninstanced, as the io_decl path already does) — the
            // bare typedef clone is the exception (§ retCloneInst9).
            UHDM::instance* useInst9 = tsInst ? tsInst : retCloneInst9;
            if (tpRet535)
                useInst9 = nullptr;  // § tpRetBindsDefault535: the shared default object
            // An ANONYMOUS class_typespec — the class-HANDLE return minted at
            // the return-type token — never carries a vpiInstance, in any
            // listing and either view (SeqDriver golden: 855 of them, all
            // uninstanced; repro r2 `function D C::h()`).  Only a NAMED class
            // typespec takes one — and § 156's newly named returns take it by
            // exactly this line: golden's NAMED return typespec in a PACKAGE
            // FREE FUNCTION or an OUT-OF-BODY body carries `vpiInstance` = the
            // home package (`g156_a_mech.sv` lines 42/45/50/51), while the same
            // return inside a CLASS METHOD carries none — which is `tsInst`
            // read verbatim.
            if (ts->UhdmType() == UHDM::uhdmclass_typespec &&
                (ts->VpiName().empty() ||
                 tpGroupTs87.count((const UHDM::typespec*)ts)))
                useInst9 = nullptr;
            // § sharedTdRefNoRestamp9, SITE 2 of 4 — the RETURN type.
            // `foreignSharedTs` fenced only a typedef homed in ANOTHER
            // package; the shared object of a typedef homed in THIS package,
            // or in the class itself, was still re-stamped (arm v1 a8 / v4
            // d7_t).
            const SharedTd9 shRet9 =
                sub.returnValVar ? sharedTypedefTsRef9(*sub.returnValVar, ts)
                                 : SharedTd9::NotShared;
            if (useInst9 && shRet9 != SharedTd9::PkgClassTs &&
                shRet9 != SharedTd9::ClassOther &&
                !(shRet9 == SharedTd9::ClassKeyTs &&
                  clsKeyRefNoStamp751(comp, *sub.returnValVar, fullName)) &&
                !(sub.returnValVar && foreignSharedTs(*sub.returnValVar, ts))) {
                ts->Instance(importCopyTsInst ? importCopyTsInst : useInst9);
                stampElemTsInstance(ts, (UHDM::instance*)ts->Instance());
                if (importCopyTsInst && importCopyTsCollect)
                    importCopyTsCollect->push_back(ts);
            }
            rv->Typespec(rt);
            // § classScopedTdDeclTsUnsupported11, SITE 3 of 5 — the RETURN
            // variable.  `function uvm_resource_types::rsrc_q_t lookup_name(…)`
            // is the same declaration written at the return-type token: six
            // rows on every UVM design, at 868:12 / 1010:12 / 1065:12 /
            // 1076:12 / 1109:12 / 1269:12.
            if (auto* uts11 = protoTd747 ? nullptr : makeScopedTdUnsupTs11(sub))
                rt->Actual_typespec(uts11);
            else if (sub.returnValVar && !bcRet751 && !stRet751)  // 751: no later rebind
                deferForeignTopTs(*sub.returnValVar, rt, ts);
            // § externProtoBareTdRet747 — the ref_var is bound to the
            // typedef's own listing; the array_var keeps the typedef clone
            // the prototype compile makes (golden k14).
            if (protoTd747 == 1)
                if (auto l747 = typedefTs.find(&protoOf->getReturnType());
                    l747 != typedefTs.end() && l747->second)
                    rt->Actual_typespec(l747->second);
            // § builtinClassOutsideClassIsUnsup751 — the placeholder of the
            // Return (law at the kind's site above).
            if (bcRet751 || stRet751) {
                auto* u751 = s.MakeUnsupported_typespec();
                u751->VpiName(bcN751);
                setLoc(u751, bcR751);
                if (tsInst)
                    u751->Instance(importCopyTsInst ? importCopyTsInst : tsInst);
                rt->Actual_typespec(u751);
                if (bcRet751)
                    builtinRet751().insert(rv);
            }
            // § oobRetPlaceholderHomePkg747 (r11u747,
            // R11U747_RETPLACEHOLDERINST_OFF; cases
            // tests/probe/r11u747repro/cases/R) — § scopedTdUnsupTsHomePkg-
            // Instance83's wall at the RETURN variable: the placeholder of an
            // out-of-body definition's `Owner::td` return type takes the
            // home package as vpiInstance, the same pointer the local's
            // placeholder takes (`tsInst`, null for an in-body method).
            // Golden: `function d::ok_t d::keys();` over an inherited
            // `typedef K ok_t[$]` (r01; UVM uvm_lru_cache::keys), against
            // the in-body twin (r04), uninstanced on both sides.
            if (tsInst && rt->Actual_typespec() &&
                rt->Actual_typespec()->UhdmType() ==
                    UHDM::uhdmunsupported_typespec &&
                !rt->Actual_typespec()->Instance() &&
                !classScopedTdUnsupName11(sub).empty() &&
                lawOn(747, "R11U747_RETPLACEHOLDERINST_OFF")) {
                auto* u747 = (UHDM::typespec*)rt->Actual_typespec();
                u747->Instance(importCopyTsInst ? importCopyTsInst : tsInst);
                if (importCopyTsInst && importCopyTsCollect)
                    importCopyTsCollect->push_back(u747);
                lawTrace(747, "§ oobRetPlaceholderHomePkg747", fullName);
            }
            // § tpProtoRetDefaultTs432 (r11u432, R11U432_TPRETTS_OFF; cases
            // tests/probe/r11u432repro/cases/TP; sv-tests hdlconvertor
            // p193_2's line(3)) — the CLASS-BODY PROTOTYPE of an `extern`
            // method returning the class's TYPE PARAMETER (§ tpRetOobRefVar424's
            // ref_var) references the type parameter's DEFAULT typespec, the
            // object the class's type_parameter itself references: Surelog
            // compiles the prototype in the class header, where the name binds
            // to the parameter's default (`type T = int` -> the int_typespec at
            // `int`, a typedef default with its alias, `logic [3:0]` with its
            // range).  Ours minted a fresh typespec at the `T` token.  The
            // out-of-body definition (class_var over C::T) is untouched.
            // (§ scopedTypeParamIsUnsup751: a prototype return written `C::T`
            // keeps the placeholder, golden s02 4:21.)
            if (tpProtoRet432 && !stRet751 && m && m->UhdmType() == UHDM::uhdmclass_defn &&
                lawOn(432, "R11U432_TPRETTS_OFF")) {
                UHDM::typespec* def432 = nullptr;
                if (auto* ps432 = ((UHDM::class_defn*)m)->Parameters())
                    for (auto* p432 : *ps432)
                        if (p432->UhdmType() == UHDM::uhdmtype_parameter &&
                            p432->VpiName() == sub.getReturnType().name)
                            if (auto* r432 = ((UHDM::type_parameter*)p432)->Typespec())
                                def432 = (UHDM::typespec*)r432->Actual_typespec();
                if (def432) {
                    rt->Actual_typespec(def432);
                    lawTrace(432, "tpProtoRetDefaultTs432", fullName);
                }
                else
                    lawTrace(432, "tpProtoRetDefaultTs432", "abstain " + fullName);
            }
            // A struct/enum/unpacked-array return's shared typespec sits at
            // the typedef, so the return var takes the return-TYPE syntax
            // span instead (a typedef'd-vector clone likewise).
            // § unionRetVarAtTypeToken237 (r11u237, R11U237_UNIONRET_OFF) —
            // a union typedef's return variable likewise: golden locates the
            // union_var at the written return type exactly as the struct_var
            // (grid tests/probe/r11u237repro/cases/CU u04 against its struct
            // twin u08, u12 package, u13 module).
            const bool unionRet237 =
                ts->UhdmType() == UHDM::uhdmunion_typespec &&
                lawOn(237, "R11U237_UNIONRET_OFF");
            if (unionRet237)
                lawTrace(237, "unionRetVarAtTypeToken237", std::string(sub.name));
            // § unitTdRetVarAtTypeToken245 (r11u245, R11U245_UNITRETLOC_OFF;
            // case tools/probe/r11u245repro US/u07) — a function returning a
            // $UNIT scalar or predefined-kind typedef: golden locates the
            // return variable at the written return type (`function automatic
            // ustr_t f` string_var 5:22-5:28) exactly as for a package
            // typedef's return (pkgUnitRet9); ours copied the shared
            // typedef's span (3:9-3:15).  Only the kinds § unitTdLawS245
            // reads (the aggregates already take the type token above).
            bool unitRetLoc245 = false;
            if (unitRet245 && !crossImplicitRet &&
                (ts->UhdmType() == UHDM::uhdmlogic_typespec ||
                 ts->UhdmType() == UHDM::uhdmbit_typespec ||
                 ts->UhdmType() == UHDM::uhdmint_typespec ||
                 ts->UhdmType() == UHDM::uhdminteger_typespec ||
                 ts->UhdmType() == UHDM::uhdmbyte_typespec ||
                 ts->UhdmType() == UHDM::uhdmshort_int_typespec ||
                 ts->UhdmType() == UHDM::uhdmlong_int_typespec ||
                 ts->UhdmType() == UHDM::uhdmstring_typespec ||
                 ts->UhdmType() == UHDM::uhdmreal_typespec ||
                 ts->UhdmType() == UHDM::uhdmshort_real_typespec ||
                 ts->UhdmType() == UHDM::uhdmtime_typespec) &&
                lawOn(245, "R11U245_UNITRETLOC_OFF")) {
                unitRetLoc245 = true;
                lawTrace(245, "unitTdRetVarAtTypeToken245", std::string(sub.name));
            }
            if (ts->UhdmType() == UHDM::uhdmstruct_typespec ||
                ts->UhdmType() == UHDM::uhdmenum_typespec ||
                ts->UhdmType() == UHDM::uhdmarray_typespec || unionRet237 ||
                typedefRetClone || pkgUnitRet9 || unitRetLoc245 ||
                retShareTd729 /* the variable keeps the return type's span */) {
                if (auto* rsyn = retTypeSyn175(sub)) {
                    auto rr9 = rsyn->sourceRange();
                    std::string rw9 = rawText(rr9);
                    auto re9 = rr9.end();
                    while (!rw9.empty() &&
                           (rw9.back() == ' ' || rw9.back() == '\t')) {
                        rw9.pop_back();
                        re9 = re9 - 1;
                    }
                    setLoc(rv, SourceRange(rr9.start(), re9));
                }
            }
            else {
                copyLoc(rv, tpRet535 ? tsLoc535 : ts);
                // § tpRetOobRefVar424 — the class_var keeps the whole name.
                if (oobTpUt424 && ts == oobTpUt424)
                    setLoc(rv, oobTpRange424);
                // § classTdRetVarAtTypeToken412 (r11u412,
                // R11U412_CLSTDRETLOC_OFF; cases
                // tools/probe/r11u412repro/cases/OR) — a function whose
                // return type names a typedef the CLASS declares, of a
                // scalar or predefined kind (`typedef int T; function T
                // h();`, its `extern` prototype, its out-of-body
                // `function C::T C::f()`): golden locates the return
                // variable at the written return type (or01 h 7:14-7:15,
                // f's prototype 5:21-5:22, the definition's class_var
                // 10:10-10:14 over `C::T`), as § unitTdRetVarAtTypeToken245
                // does for a $unit typedef; ours copied the typedef's span.
                if (sub.getReturnType().kind == SymbolKind::TypeAlias &&
                    !crossImplicitRet &&
                    (ts->UhdmType() == UHDM::uhdmlogic_typespec ||
                     ts->UhdmType() == UHDM::uhdmbit_typespec ||
                     ts->UhdmType() == UHDM::uhdmint_typespec ||
                     ts->UhdmType() == UHDM::uhdminteger_typespec ||
                     ts->UhdmType() == UHDM::uhdmbyte_typespec ||
                     ts->UhdmType() == UHDM::uhdmshort_int_typespec ||
                     ts->UhdmType() == UHDM::uhdmlong_int_typespec ||
                     ts->UhdmType() == UHDM::uhdmstring_typespec ||
                     ts->UhdmType() == UHDM::uhdmreal_typespec ||
                     ts->UhdmType() == UHDM::uhdmshort_real_typespec ||
                     ts->UhdmType() == UHDM::uhdmtime_typespec) &&
                    lawOn(412, "R11U412_CLSTDRETLOC_OFF"))
                    if (auto* tsc412 = sub.getReturnType().getParentScope();
                        tsc412 && tsc412->asSymbol().kind == SymbolKind::ClassType &&
                        sub.getParentScope() &&
                        &sub.getParentScope()->asSymbol() == &tsc412->asSymbol() &&
                        retIsTypedef412(sub))
                        if (auto* rsyn412 = retTypeSyn175(sub);
                            rsyn412 && rsyn412->kind == syntax::SyntaxKind::NamedType) {
                            auto rr412 = rsyn412->sourceRange();
                            std::string rw412 = rawText(rr412);
                            auto re412 = rr412.end();
                            while (!rw412.empty() &&
                                   (rw412.back() == ' ' || rw412.back() == '\t')) {
                                rw412.pop_back();
                                re412 = re412 - 1;
                            }
                            setLoc(rv, SourceRange(rr412.start(), re412));
                            lawTrace(412, "classTdRetVarAtTypeToken412",
                                     std::string(sub.name));
                        }
                // § tdAtomRetAliasTwin412 (r11u412, R11U412_RETALIASTWIN_OFF;
                // cases tools/probe/r11u412repro/cases/OR) — a function whose
                // return type names a CLASS- or MODULE-scope typedef of an
                // integer atom, string, real or time kind binds, once per
                // function (its first listing: the class body, or the module
                // definition), a twin of the typedef's typespec: same kind,
                // named after the typedef, at the typedef's span, its
                // vpiTypedefAlias a ref_typespec to the typedef's own object
                // (golden or01 two `int_typespec (T)` twins for f and h, or04
                // S/R/B, or05 T and U twice; hdlconvertor p154_1 and p190);
                // every later listing of the same function binds the
                // typedef's own object, as before.
                if (sub.getReturnType().kind == SymbolKind::TypeAlias &&
                    !crossImplicitRet && sub.returnValVar &&
                    (ts->UhdmType() == UHDM::uhdmint_typespec ||
                     ts->UhdmType() == UHDM::uhdminteger_typespec ||
                     ts->UhdmType() == UHDM::uhdmbyte_typespec ||
                     ts->UhdmType() == UHDM::uhdmshort_int_typespec ||
                     ts->UhdmType() == UHDM::uhdmlong_int_typespec ||
                     ts->UhdmType() == UHDM::uhdmstring_typespec ||
                     ts->UhdmType() == UHDM::uhdmreal_typespec ||
                     ts->UhdmType() == UHDM::uhdmshort_real_typespec ||
                     ts->UhdmType() == UHDM::uhdmtime_typespec) &&
                    lawOn(412, "R11U412_RETALIASTWIN_OFF"))
                    if (auto* asc412 = sub.getReturnType().getParentScope();
                        asc412 && (asc412->asSymbol().kind == SymbolKind::ClassType ||
                                   asc412->asSymbol().kind == SymbolKind::InstanceBody) &&
                        retIsTypedef412(sub)) {
                        static std::set<const void*> seen412;
                        if (seen412.insert((const void*)&sub).second) {
                            UHDM::typespec* tw412 = nullptr;
                            switch (ts->UhdmType()) {
                                case UHDM::uhdmint_typespec: tw412 = s.MakeInt_typespec(); break;
                                case UHDM::uhdminteger_typespec: tw412 = s.MakeInteger_typespec(); break;
                                case UHDM::uhdmbyte_typespec: tw412 = s.MakeByte_typespec(); break;
                                case UHDM::uhdmshort_int_typespec: tw412 = s.MakeShort_int_typespec(); break;
                                case UHDM::uhdmlong_int_typespec: tw412 = s.MakeLong_int_typespec(); break;
                                case UHDM::uhdmstring_typespec: tw412 = s.MakeString_typespec(); break;
                                case UHDM::uhdmreal_typespec: tw412 = s.MakeReal_typespec(); break;
                                case UHDM::uhdmshort_real_typespec: tw412 = s.MakeShort_real_typespec(); break;
                                case UHDM::uhdmtime_typespec: tw412 = s.MakeTime_typespec(); break;
                                default: break;
                            }
                            if (tw412) {
                                tw412->VpiName(sub.getReturnType().name);
                                copyLoc(tw412, ts);
                                tw412->VpiFile(ts->VpiFile());
                                switch (ts->UhdmType()) {
                                    case UHDM::uhdmint_typespec:
                                        ((UHDM::int_typespec*)tw412)->VpiSigned(((UHDM::int_typespec*)ts)->VpiSigned()); break;
                                    case UHDM::uhdminteger_typespec:
                                        ((UHDM::integer_typespec*)tw412)->VpiSigned(((UHDM::integer_typespec*)ts)->VpiSigned()); break;
                                    case UHDM::uhdmbyte_typespec:
                                        ((UHDM::byte_typespec*)tw412)->VpiSigned(((UHDM::byte_typespec*)ts)->VpiSigned()); break;
                                    case UHDM::uhdmshort_int_typespec:
                                        ((UHDM::short_int_typespec*)tw412)->VpiSigned(((UHDM::short_int_typespec*)ts)->VpiSigned()); break;
                                    case UHDM::uhdmlong_int_typespec:
                                        ((UHDM::long_int_typespec*)tw412)->VpiSigned(((UHDM::long_int_typespec*)ts)->VpiSigned()); break;
                                    default: break;
                                }
                                auto* ar412 = s.MakeRef_typespec();
                                ar412->VpiFullName(std::string(sub.getReturnType().name));
                                ar412->VpiParent(tw412);
                                ar412->Actual_typespec(ts);
                                tw412->Typedef_alias(ar412);
                                rt->Actual_typespec(tw412);
                                lawTrace(412, "tdAtomRetAliasTwin412", std::string(sub.name));
                            }
                        }
                    }
                // § scopedClassRetQualSpan283 — the return VARIABLE keeps the
                // whole written type (golden v150 class_var 9:22-9:29):
                // compileVariable populates it at the data type node.
                if (scopedRet283)
                    if (auto* rsyn283 = retTypeSyn175(sub))
                        setLoc(rv, rsyn283->sourceRange());
                // § classTdRetSharesTypedefTs200 — a LATE-BOUND return (the
                // bare `ref_var` of § ownNamedAliasRetIsRefVar177, a typedef of
                // the declaring class itself) keeps the return token's span
                // (golden `lc_t get()` ref_var 8:14-8:18 while its typespec
                // sits at the typedef, 6:13-6:14).
                // § classTdRetVarKeepsWrittenLoc202v (v11u202, the
                // adversarial verification of r11u202;
                // R11V202_TDRETVAR_OFF) — EVERY return variable of such a
                // return keeps its own written span AND file, not only the
                // late-bound ref_var's span: golden `function
                // uvm_resource_types::rsrc_q_t lookup_name(...)` class_var
                // at uvm_pkg.sv 16092:12-16092:40 where the law copied the
                // typedef's 15203:11-15203:20, and `static function
                // this_type get();` ref_var in uvm_callback.svh where the
                // law kept the specialization typedef's file (setLoc keeps
                // an existing VpiFile): map 12's AWAY records N2467 and
                // N2468.  Grid tools/probe/v11u202repro/cases/TR.
                const bool retVar202v =
                    classTdRet200 && (lawFixOn(202, "R11V202_TDRETVAR_OFF") && !landingOff(202));
                if (classTdRet200 &&
                    (rv->UhdmType() == UHDM::uhdmref_var || retVar202v))
                    if (auto* rsynT = retTypeSyn175(sub)) {
                        if (retVar202v) {
                            rv->VpiFile("");
                            lawTrace(202, "classTdRetVarKeepsWrittenLoc202v",
                                     std::string(sub.name));
                        }
                        setLoc(rv, rsynT->sourceRange());
                    }
                // § tfSigningSpanFollowsCompilePath200 — the RETURN VARIABLE
                // of a builtin return type spans the whole written data type,
                // its signing keyword included, whatever its typespec's span:
                // compileVariable ends with `populateCoreMembers(declarationId,
                // declarationId, result)` on the Data_type node (CompileType.cpp
                // compileVariable), while the typespec keeps
                // compileBuiltinTypespec's end (an integer atom ends at the
                // type keyword under `signed`, a bit / logic / reg at it under
                // `unsigned`).  Golden `function int signed f2` int_var
                // 3:12-3:22 against its int_typespec 3:12-3:15.  Switch
                // R11U200_SIGNSPAN_OFF.
                if (auto* rsyn200 = retTypeSyn175(sub);
                    rsyn200 && syntax::IntegerTypeSyntax::isKind(rsyn200->kind) &&
                    rsyn200->as<syntax::IntegerTypeSyntax>().signing.valid() &&
                    (lawOn(200, 202, "R11U200_SIGNSPAN_OFF") && !landingOff(202))) {
                    auto rr200 = rsyn200->sourceRange();
                    if (rr200.start() != SourceLocation::NoLocation) {
                        int ol200 = rv->VpiEndColumnNo();
                        setLoc(rv, rr200);
                        if (rv->VpiEndColumnNo() != ol200)
                            lawTrace(200, "tfSigningSpanFollowsCompilePath200",
                                     "retvar " + std::string(sub.name));
                    }
                }
            }
            // § oobScopedClsTdRetUnsup412 (r11u412, R11U412_OOBSCOPEDRET_OFF;
            // cases tools/probe/r11u412repro/cases/OR) — the out-of-body
            // definition of a method of a `$unit` class whose return type is
            // written `C::T` (T a typedef of that class, any kind): golden
            // binds an unsupported_typespec named as written and spanned at
            // `C::` (or01 `C::T`, or03 `C::V` and `C::S`, or04 `C::B` and
            // `C::L`; hdlconvertor p154_1, p190).  Surelog compiles the
            // definition in $unit, where the class typedef is not in scope,
            // and the design-level function is never repaired; a package home
            // resolves it (or02).
            if (!protoOf && !crossImplicitRet && rv->Typespec() &&
                sub.getReturnType().kind == SymbolKind::TypeAlias &&
                lawOn(412, "R11U412_OOBSCOPEDRET_OFF"))
                if (auto* tsc412 = sub.getReturnType().getParentScope();
                    tsc412 && tsc412->asSymbol().kind == SymbolKind::ClassType &&
                    sub.getParentScope() &&
                    &sub.getParentScope()->asSymbol() == &tsc412->asSymbol() &&
                    tsc412->asSymbol().getParentScope() &&
                    tsc412->asSymbol().getParentScope()->asSymbol().kind ==
                        SymbolKind::CompilationUnit &&
                    retIsTypedef412(sub))
                    if (auto* rsyn412 = retTypeSyn175(sub);
                        rsyn412 && rsyn412->kind == syntax::SyntaxKind::NamedType &&
                        rsyn412->as<syntax::NamedTypeSyntax>().name->kind ==
                            syntax::SyntaxKind::ScopedName) {
                        auto rr412 = rsyn412->sourceRange();
                        auto& sn412 = rsyn412->as<syntax::NamedTypeSyntax>()
                                          .name->as<syntax::ScopedNameSyntax>();
                        if (sn412.left->kind == syntax::SyntaxKind::IdentifierName &&
                            sn412.right->kind == syntax::SyntaxKind::IdentifierName) {
                            auto* uts412 = s.MakeUnsupported_typespec();
                            uts412->VpiName(
                                std::string(sn412.left->as<syntax::IdentifierNameSyntax>()
                                                .identifier.valueText()) +
                                "::" +
                                std::string(sn412.right->as<syntax::IdentifierNameSyntax>()
                                                .identifier.valueText()));
                            setLoc(uts412, SourceRange(rr412.start(),
                                                       sn412.right->sourceRange().start()));
                            rv->Typespec()->Actual_typespec(uts412);
                            lawTrace(412, "oobScopedClsTdRetUnsup412",
                                     std::string(uts412->VpiName()));
                        }
                    }
            // § ifaceClsScopedArgUnsup414, the RETURN half (IT/it03
            // `function ic::i_t g();`) — a return written `ic::T` with `ic` an
            // interface class binds an unsupported_typespec named as written,
            // spanned at `ic::`.
            if (!crossImplicitRet && rv->Typespec() &&
                sub.getReturnType().kind == SymbolKind::TypeAlias &&
                lawOn(414, "R11U414_IFCLSARG_OFF"))
                if (auto* tsc414 = sub.getReturnType().getParentScope();
                    tsc414 && tsc414->asSymbol().kind == SymbolKind::ClassType &&
                    tsc414->asSymbol().as<ClassType>().isInterface)
                    if (auto* rsyn414 = retTypeSyn175(sub);
                        rsyn414 && rsyn414->kind == syntax::SyntaxKind::NamedType &&
                        rsyn414->as<syntax::NamedTypeSyntax>().name->kind ==
                            syntax::SyntaxKind::ScopedName) {
                        auto rr414 = rsyn414->sourceRange();
                        auto& sn414 = rsyn414->as<syntax::NamedTypeSyntax>()
                                          .name->as<syntax::ScopedNameSyntax>();
                        if (sn414.left->kind == syntax::SyntaxKind::IdentifierName &&
                            sn414.right->kind == syntax::SyntaxKind::IdentifierName) {
                            auto* u414 = s.MakeUnsupported_typespec();
                            u414->VpiName(
                                std::string(sn414.left->as<syntax::IdentifierNameSyntax>()
                                                .identifier.valueText()) +
                                "::" +
                                std::string(sn414.right->as<syntax::IdentifierNameSyntax>()
                                                .identifier.valueText()));
                            setLoc(u414, SourceRange(rr414.start(),
                                                     sn414.right->sourceRange().start()));
                            if (ifaceTdResolves595(tsc414, &sub.getReturnType())) {
                                // binds the typedef's own object (golden
                                // S/s03_mod class_var -> int_typespec (T)
                                // 3:11-3:14), no twin.
                                // § ifaceTdReaderFirst749v -- a module home
                                // writes 414's object; only a deferred reader
                                // of its own class is rebound at the end.
                                if (ifaceTdModFix749v(tsc414)) {
                                    rv->Typespec()->Actual_typespec(u414);
                                    auto tit749 = typedefTs.find(&sub.getReturnType());
                                    if ((tit749 == typedefTs.end() || !tit749->second) &&
                                        ifaceTdOwnQual749v(sn414.left, tsc414))
                                        ifaceTdDefer749().push_back(
                                            {rv->Typespec(),
                                             (const void*)&sub.getReturnType()});
                                }
                                else if (auto tit595 = typedefTs.find(&sub.getReturnType());
                                    tit595 != typedefTs.end() && tit595->second)
                                    rv->Typespec()->Actual_typespec(tit595->second);
                                else if (ifaceTdModHome749(tsc414))
                                    // § ifaceScopedTdModHome749 -- bound at
                                    // the design's end.
                                    ifaceTdDefer749().push_back(
                                        {rv->Typespec(), (const void*)&sub.getReturnType()});
                                lawTrace(595, "§ ifaceScopedTdResolves595",
                                         "ret " + std::string(sub.name));
                            }
                            else {
                            rv->Typespec()->Actual_typespec(u414);
                            lawTrace(414, "ifaceClsScopedArgUnsup414",
                                     "ret " + std::string(sub.name));
                            }
                            // § ifaceClsRetVarAtType595 (r11u595,
                            // R11U595_IFACERETLOC_OFF; IT/it03, VI/vi10) —
                            // the return variable spans the whole written
                            // `ic::T` (golden class_var 7:12-7:19): it
                            // copied the typedef's typespec span, which
                            // became the interface class's typedef object
                            // (3:11-3:14) once § ifaceClassListed595 lists
                            // the class and emits its typedefs.
                            if (lawOn(595, "R11U595_IFACERETLOC_OFF")) {
                                setLoc(rv, rr414);
                                lawTrace(595, "§ ifaceClsRetVarAtType595",
                                         std::string(sub.name));
                            }
                        }
                    }
            // A packed-array-of-VECTOR return (word[1:0], element a named
            // vector typedef) is a packed_array_var carrying the ARRAY range
            // and a bare logic_var element — Surelog. makeEnumArrayVar only
            // populates the enum-element form; add the vector form here.
            if (rv->UhdmType() == UHDM::uhdmpacked_array_var &&
                !((UHDM::packed_array_var*)rv)->Ranges()) {
                auto& rct = sub.getReturnType().getCanonicalType();
                if (rct.kind == SymbolKind::PackedArrayType) {
                    auto pr = rct.as<PackedArrayType>().range;
                    auto* rng = s.MakeRange();
                    rng->VpiParent(rv);
                    copyLoc(rng, ts);
                    // The range and its bounds anchor at the DIM tokens
                    // ([1:0] / 1 / 0) when the return-type syntax has them.
                    std::vector<DimSpan> rSpans;
                    if (auto* rsyn9 = retTypeSyn175(sub)) {
                        auto rr9 = rsyn9->sourceRange();
                        if (rr9.start() != SourceLocation::NoLocation)
                            rSpans = scanDimSpans(
                                std::string(rawText(rr9)), rr9.start());
                    }
                    const DimSpan* rds = rSpans.empty() ? nullptr : &rSpans[0];
                    if (rds)
                        setLoc(rng, rds->range);
                    auto mkC = [&](int32_t v,
                                   const SourceRange* bl) -> UHDM::expr* {
                        auto* c = s.MakeConstant();
                        c->VpiDecompile(std::to_string(v));
                        c->VpiSize(64);
                        c->VpiValue("UINT:" + std::to_string(v));
                        c->VpiConstType(vpiUIntConst);
                        c->VpiParent(rng);
                        if (bl)
                            setLoc(c, *bl);
                        return c;
                    };
                    rng->Left_expr(mkC(pr.left, rds ? &rds->left : nullptr));
                    rng->Right_expr(mkC(pr.right, rds ? &rds->right : nullptr));
                    auto* rvec = s.MakeRangeVec();
                    rvec->push_back(rng);
                    ((UHDM::packed_array_var*)rv)->Ranges(rvec);
                    // § structElemLocalVar687: the return's struct element
                    // where the array form abstained (pkgOpBound687)
                    UHDM::variables* ev = structElemVar687(
                        ts, sub.getReturnType(), retTypeSyn175(sub), fullName);
                    if (!ev)
                        ev = s.MakeLogic_var();
                    ev->VpiParent(rv);
                    ev->VpiFullName(fullName);
                    auto* elems = s.MakeAnyVec();
                    elems->push_back(ev);
                    ((UHDM::packed_array_var*)rv)->Elements(elems);
                    // The array logic_typespec carries an Elem_typespec ->
                    // the element typedef's (word) typespec.
                    if (ts->UhdmType() == UHDM::uhdmlogic_typespec &&
                        !((UHDM::logic_typespec*)ts)->Elem_typespec()) {
                        auto& et = rct.as<PackedArrayType>().elementType;
                        UHDM::typespec* wts = nullptr;
                        if (auto it0 = typedefTs.find(&et); it0 != typedefTs.end())
                            wts = it0->second;
                        else
                            // § tdMapIdOrder608 (v11u608): the first typedef whose canonical type is the element's wins; creation order, not address (LawState.h byId608).
                            for (auto* e608 : byId608(typedefTs, [](const auto& e) { return e.second; }, "R11U608_TDMAPORDER_OFF")) {
                                auto& [sym0, tsp0] = *e608;
                                if (sym0->kind == SymbolKind::TypeAlias &&
                                    &sym0->as<TypeAliasType>()
                                            .getCanonicalType() ==
                                        &et.getCanonicalType()) {
                                    wts = tsp0;
                                    break;
                                }
                            }
                        if (wts && et.kind == SymbolKind::TypeAlias) {
                            // The element ref points at a fresh NAMED clone of
                            // the typedef (Typedef_alias -> the shared/canonical
                            // ts), matching Surelog — not the canonical directly
                            // (mirrors the typedef'd-arg path below).
                            auto& elAlias = et.as<TypeAliasType>();
                            const syntax::SyntaxNode* targetSyn = nullptr;
                            if (auto asyn = elAlias.getSyntax())
                                if (asyn->kind ==
                                    syntax::SyntaxKind::TypedefDeclaration)
                                    targetSyn =
                                        asyn->as<syntax::TypedefDeclarationSyntax>()
                                            .type;
                            bypassTypedefShare = true;
                            auto* cl = makeTypespec(elAlias, targetSyn);
                            bypassTypedefShare = false;
                            cl->VpiName(elAlias.name);
                            auto* art = s.MakeRef_typespec();
                            art->VpiFullName(elAlias.name);
                            art->VpiParent(cl);
                            art->Actual_typespec(wts);
                            ((UHDM::logic_typespec*)cl)->Typedef_alias(art);
                            // This element clone is minted AFTER the return
                            // typespec was instanced, so it misses that stamp;
                            // in a package the whole per-use family carries
                            // the package (PackedUnpackedIo).
                            if (!cl->Instance())
                                if (auto* ci0 = ts->Instance())
                                    cl->Instance((UHDM::instance*)ci0);
                            auto* ert = s.MakeRef_typespec();
                            ert->VpiParent(ts);
                            ert->Actual_typespec(cl);
                            ((UHDM::logic_typespec*)ts)->Elem_typespec(ert);
                        }
                        else if (wts) {
                            auto* ert = s.MakeRef_typespec();
                            ert->VpiParent(ts);
                            ert->Actual_typespec(wts);
                            ((UHDM::logic_typespec*)ts)->Elem_typespec(ert);
                        }
                        // The outer ts carries its OWN [1:0] range (dim-token
                        // locs), parented at the ts (Surelog).
                        if (!((UHDM::logic_typespec*)ts)->Ranges()) {
                            auto* trng = s.MakeRange();
                            trng->VpiParent(ts);
                            const DimSpan* tds =
                                rSpans.empty() ? nullptr : &rSpans[0];
                            if (tds)
                                setLoc(trng, tds->range);
                            auto mkT = [&](int32_t bv,
                                           const SourceRange* bl)
                                -> UHDM::expr* {
                                auto* c9 = s.MakeConstant();
                                c9->VpiDecompile(std::to_string(bv));
                                c9->VpiSize(64);
                                c9->VpiValue("UINT:" + std::to_string(bv));
                                c9->VpiConstType(vpiUIntConst);
                                c9->VpiParent(trng);
                                if (bl)
                                    setLoc(c9, *bl);
                                return c9;
                            };
                            trng->Left_expr(
                                mkT(pr.left, tds ? &tds->left : nullptr));
                            trng->Right_expr(
                                mkT(pr.right, tds ? &tds->right : nullptr));
                            auto* tvec = s.MakeRangeVec();
                            tvec->push_back(trng);
                            ((UHDM::logic_typespec*)ts)->Ranges(tvec);
                        }
                    }
                }
            }
            // § inlineAggReturnVarSpan299 (r11u299) — a function whose return
            // type is an INLINE packed struct or union with packed dimensions
            // (`function struct packed {..} [1:0] f(...)`) has a return
            // variable spanning the whole written data type, dimensions
            // included: compileVariable ends with
            // `populateCoreMembers(declarationId, declarationId, result)` on the
            // Data_type node (the § tfSigningSpanFollowsCompilePath200 decode);
            // ours spanned `struct packed`.  Golden grid
            // tools/probe/r11u299repro/cases/RF: r01 module function, r03 a
            // union, r04 a class method, r05 a $unit function, r06 a multi-line
            // type (golden logic_var 3:22-3:63 where ours read 3:22-3:35).  A
            // return type without dimensions is not this shape (r02, stage 1
            // on every binary).  Switch R11U299_INLAGGRET_OFF.
            if (auto* rsyn299 = retTypeSyn175(sub);
                rsyn299 && rv &&
                (rsyn299->kind == syntax::SyntaxKind::StructType ||
                 rsyn299->kind == syntax::SyntaxKind::UnionType) &&
                !rsyn299->as<syntax::StructUnionTypeSyntax>().dimensions.empty() &&
                rv->UhdmType() == UHDM::uhdmlogic_var &&
                lawOn(299, "R11U299_INLAGGRET_OFF")) {
                auto rr299 = rsyn299->sourceRange();
                if (rr299.start() != SourceLocation::NoLocation) {
                    auto o299 = std::make_tuple(rv->VpiLineNo(), rv->VpiColumnNo(),
                                                rv->VpiEndLineNo(), rv->VpiEndColumnNo());
                    setLoc(rv, rr299);
                    if (o299 != std::make_tuple(rv->VpiLineNo(), rv->VpiColumnNo(),
                                                rv->VpiEndLineNo(), rv->VpiEndColumnNo()))
                        lawTrace(299, "inlineAggReturnVarSpan299", std::string(sub.name));
                }
            }
            ((UHDM::function*)tf)->Return(rv);
            }
        }

        auto* ios = s.MakeIo_declVec();
        // § externProtoFormalsFromPrototype175 (r11u175) — the CLASS-BODY
        // listing of an `extern` method (`protoOf` set) lists the formals
        // Surelog compiled from the PROTOTYPE, not the out-of-body
        // definition's: CompileHelper::compileFunctionPrototype /
        // compileTaskPrototype (CompileStmt.cpp) run compileTfPortList over
        // the prototype's own Tf_port_list, and the definition's later
        // compile finds that object already populated (`if (func->Io_decls()
        // || ...) return true;`, CompileStmt.cpp compileFunction) and leaves
        // it.  So every io_decl of that listing, its default constant, its
        // typespec and its range bounds are located at the PROTOTYPE's
        // tokens (golden uvm_component::new io_decl `name` 76:31-76:35, the
        // prototype, where ours read the definition 1728:37-1728:41).  The
        // package listing's definition (`C::m`) keeps the definition's
        // formals.  Grid tools/probe/r11u175uvm/cases/f4.  Switch
        // R11U175_FSPAN_OFF (R11U175_OFF drops every r11u175 law).
        auto args175 = sub.getArguments();
        if (protoOf && lawOn(175, "R11U175_FSPAN_OFF") &&
            protoOf->getArguments().size() == args175.size())
            args175 = protoOf->getArguments();
        for (auto arg : args175) {
            auto* io = s.MakeIo_decl();
            io->VpiName(arg->name);
            io->VpiParent(tf);
            switch (arg->direction) {
                case ArgumentDirection::In:
                    io->VpiDirection(vpiInput);
                    break;
                case ArgumentDirection::Out:
                    io->VpiDirection(vpiOutput);
                    break;
                case ArgumentDirection::InOut:
                    io->VpiDirection(vpiInout);
                    break;
                case ArgumentDirection::Ref:
                    io->VpiDirection(vpiRef);
                    break;
                default:
                    noteUnsupported("subroutine arg direction");
                    break;
            }
            setLoc(io, nameSpan(arg->location, arg->name));
            // A DEFAULT VALUE becomes the io_decl's vpiExpr (unparented, at the
            // default expression's own span).
            // § noDirNamedTypeDefaultDropped30 — ...except on a formal written
            // with NO tf_port_direction KEYWORD whose DATA TYPE is a plain type
            // IDENTIFIER, where Surelog drops the default value entirely.  The
            // rule this replaces read the drop off `= null` alone (r10uvm7/c5:
            // `f1(input K k=null)` keeps the vpiNullConst, `f2(K k=null)` does
            // not) and generalised it to every no-direction null; the 2x2 says
            // the null was incidental and the TYPE SPELLING is the whole key.
            // Measured both directions on t40a/t40b/t40c, every cell:
            //   DROPPED   `e40_t e = E1`, `i40_t k = 3` (typedef of int),
            //             `s40_t s = "x"` (typedef of string), `s40_t v='{..}`,
            //             `h40 h = null`, `pc40#(int) h = null`,
            //             `e40_t e = e40_t'(1)` — any bare type identifier,
            //             parameterised or not, whatever the default's shape.
            //   KEPT      every BUILT-IN keyword type (`int`, `int unsigned`,
            //             `bit[3:0]`, `logic`, `logic[7:0]`, `byte`, `real`,
            //             `time`, `string`, and — the cells that refute the
            //             old rule — `chandle h = null` and `event e = null`);
            //             an INLINE anonymous `enum`/packed `struct`; a SCOPED
            //             type name (`q40b::f40_t v = q40b::F1`, `q40b::g40 h
            //             = null`); a `virtual if40c vi = null`; and anything
            //             at all once the formal carries its OWN direction
            //             keyword.  An INHERITED direction does not count
            //             (`f(input string s, e40_t e=E1)` drops `e`).
            // It is a SUBROUTINE rule, not a class-method rule: the same cells
            // drop in a package function, a module function, a module task and
            // at $unit scope, in extern prototypes and out-of-body definitions
            // alike.  Reach: 89 io_decl keys on Scoreboard alone — every
            // `uvm_radix_enum radix=UVM_NORADIX`, `uvm_predict_e kind=
            // UVM_PREDICT_DIRECT`, `uvm_hier_e hier=UVM_HIER` and
            // `uvm_reg_addr_t offset=0` written without a direction, while the
            // 152 `input uvm_path_e path=UVM_DEFAULT_PATH`-shaped ones stay.
            // A `null` in a RETURN always keeps its vpiNullConst.
            if (auto* dv = arg->getDefaultValue()) {
                bool wroteDir9 = true;
                for (auto q9 = arg->getSyntax(); q9; q9 = q9->parent)
                    if (q9->kind == syntax::SyntaxKind::FunctionPort) {
                        wroteDir9 =
                            q9->as<syntax::FunctionPortSyntax>()
                                .direction.valid();
                        break;
                    }
                // A bare type IDENTIFIER: `NamedType` over an IdentifierName
                // or a ClassName (`cls#(int)`).  A ScopedName is not one, and
                // neither is a builtin keyword type, an inline enum/struct or
                // a `virtual` interface — those are other DataTypeSyntax kinds.
                bool bareTyId30 = false;
                {
                    const syntax::DataTypeSyntax* tsyn30 =
                        arg->getDeclaredType()->getTypeSyntax();
                    if (tsyn30 &&
                        tsyn30->kind == syntax::SyntaxKind::NamedType) {
                        auto nk30 =
                            tsyn30->as<syntax::NamedTypeSyntax>().name->kind;
                        bareTyId30 =
                            nk30 == syntax::SyntaxKind::IdentifierName ||
                            nk30 == syntax::SyntaxKind::ClassName;
                    }
                }
                // § typedFormalKeepsDefault614 — Surelog v1.95 compiles the
                // default value of EVERY formal: CompileHelper::
                // compileTfPortList (CompileStmt.cpp:2245-2253, commit
                // b2f531a3f "Keep the default value of a task/function formal
                // of a user type") removed the guard `fC->Type(type) !=
                // slStringConst` that dropped the default of a formal whose
                // data type is a bare type name written without a direction
                // keyword (§ noDirNamedTypeDefaultDropped30, measured on
                // v1.94).  Golden v1.95 keeps it on every cell of grid
                // tools/probe/r11u614repro/cases/D: a class, a parameterised
                // class, a typedef of a class / int / string / packed struct,
                // an enum, an interface class; in a class method, extern
                // prototype and out-of-body definition, static method,
                // constructor, pure virtual prototype, package / module / $unit
                // function, module task, DPI import.  The value is emitted by
                // the same path a formal with a direction keyword takes.
                bool drop30 = !wroteDir9 && bareTyId30;
                if (drop30 && lawOn(614, "R11U614_TYPEDDEFAULT_OFF") &&
                    !(dvOwnPkgParam614(*dv, sub.getParentScope()) &&
                      fixOn(614, "R11V614_PKGPARAMDV_OFF"))) {
                    drop30 = false;
                    lawTrace(614, "§ typedFormalKeepsDefault614",
                             std::string(arg->name));
                }
                // § typedFormalKeepsDefault614, verifier fix (v11u614 round
                // 2, R11V614_OWNDEFAULT_OFF; dropped with the law's switch) —
                // golden writes a default only under the io_decl of the
                // declaration whose OWN syntax carries it.  slang hands an
                // out-of-block definition's formal the prototype's default
                // (`getDefaultValue()`), but golden's definition io_decl has
                // no expression when the definition omits it: grid
                // tools/probe/v11u614repro/cases/VX x01 (extern prototype
                // `base b = null`, definition `base b`: one constant, under
                // the prototype) against x02 (the definition repeats
                // `= null`: two); x01b with `input` (the pristine binary
                // wrote the copy there too), x04 x09 x10 x12 x14 x17 x18
                // (several formals, a task, static, a parameterized class, a
                // forward typedef, a package class, a second formal).
                if (!drop30 && ownSyntaxNoDefault614(*arg) &&
                    lawOn(614, "R11U614_TYPEDDEFAULT_OFF") &&
                    fixOn(614, "R11V614_OWNDEFAULT_OFF")) {
                    drop30 = true;
                    lawTrace(614, "§ typedFormalKeepsDefault614",
                             "own syntax has no default " +
                                 std::string(arg->name));
                }
                // § pkgParamDefaultIsRef747 (r11u747, R11U747_PKGPARAMDV_OFF;
                // cases tests/probe/r11u747repro/cases/D) — a formal's default
                // that names a parameter of the package holding the
                // subroutine by its simple name is a ref_obj named as
                // written, full name through the formal
                // (`p::s::rs::file::SO`), parent the io_decl or the
                // operation it stands in, span the name: BARE in an in-class
                // listing (pure, virtual, static, constructor, task, a
                // parameterized class, the importer's copy), BOUND to the
                // parameter's value in a package subroutine and an
                // out-of-body definition — the body's own reading of the
                // same name (§ pkgParamInClassMethodStaysRef47 and the
                // package-subroutine arm), which the default missed because
                // it is emitted before the subroutine's context is set.  A
                // typedef or enum formal written without a direction keeps
                // its default too (§ typedFormalKeepsDefault614's measured
                // rule; its verifier abstained here only because the value
                // was folded).  Golden v1.96: D d01..d40; the scoped `p::SO`,
                // an enum member, a class parameter or constant and a module
                // parameter were already equal (d23 d25 d26 d27 d31).
                const bool pkgDv747 =
                    dvOwnPkgParam614(*dv, sub.getParentScope()) &&
                    lawOn(747, "R11U747_PKGPARAMDV_OFF");
                if (drop30 && pkgDv747 && !wroteDir9 && bareTyId30 &&
                    lawOn(614, "R11U614_TYPEDDEFAULT_OFF") &&
                    !ownSyntaxNoDefault614(*arg)) {
                    drop30 = false;
                    lawTrace(747, "§ pkgParamDefaultIsRef747",
                             "kept " + std::string(arg->name));
                }
                if (drop30) {
                    // nothing to emit at all
                } else {
                    // § formalDefaultBindsLikeBody13 — A FORMAL'S DEFAULT
                    // VALUE IS BOUND BY THE SAME BINDER WINDOW AS THE
                    // SUBROUTINE'S OWN BODY.
                    //
                    // Surelog does not bind a default value when it compiles
                    // it: CompileHelper::compileTfPortList (CompileStmt.cpp
                    // :1824) calls compileExpression with the io_decl as the
                    // parent and NO pexpr, so every name in it comes out an
                    // unresolved ref_obj registered on the component's
                    // getLateBinding() list.  UhdmWriter::lateBinding
                    // (UhdmWriter.cpp:3293) then walks that ref's VpiParent
                    // CHAIN in the WRITE phase — and the chain of a default
                    // value's ref runs ref -> operation(s) -> io_decl ->
                    // task_func, so the `uhdmfunction` / `uhdmtask` arm fires
                    // and matches the name against `func->Io_decls()`,
                    // `Variables()`, `Parameters()` and, one level up, the
                    // enclosing module's nets.  THE FORMAL IT FINDS IS AN
                    // io_decl OF THE SAME SUBROUTINE.
                    //
                    // Two of our cells were wrong, in OPPOSITE directions, and
                    // both came from this one site emitting the expression
                    // OUTSIDE the subroutine's binder window:
                    //   * `NetMap emptyMap` meant a ref to an EARLIER FORMAL
                    //     never had anything to bind — the head this pass
                    //     owns (`io_decl(severity)` under
                    //     `function(uvm_pkg::uvm_report)`, RHS <null>: the
                    //     SINGULAR SafeCompare on `ref_obj::Actual_group()`,
                    //     which is the only overload that can set m_failedLhs
                    //     to an ELEMENT and leave m_failedRhs null);
                    //   * classMethodNoBind was NOT in force here, so an ENUM
                    //     CONSTANT in an IN-CLASS listing's default bound while
                    //     golden left it bare — 74 cells on BuildUVMPkg alone.
                    //
                    // The window is the body's own, and nothing else:
                    // classMethodNoBind (`classScope && !oob`) and
                    // unitSubNoBind9 are set here exactly as
                    // emitTaskFuncs sets them around `emitStmt(body557(sub))`
                    // below.  MEASURED, arm v1/v2, cell -> golden:
                    //   package free function / task   `int b = a`  -> BIND
                    //   module   function / task       `int b = a`  -> BIND
                    //   INSTANTIATED interface fn      `int b = a`  -> BIND
                    //   UNinstantiated MODULE fn       `int b = a`  -> BIND
                    //   class OUT-OF-BODY definition   `int b = a`  -> BIND
                    //   class IN-BODY method           `int b = a`  -> bare
                    //   class extern PROTOTYPE listing `int v=E13_B`-> bare
                    //   `pure virtual` prototype       `int v=E13_B`-> bare
                    //   `$unit`-scope function         `int b = a`  -> bare
                    // and the two fences that are NOT this law:
                    //   UNinstantiated INTERFACE fn    `int b = a`  -> bare
                    //     (Surelog never runs lateBinding on a component it
                    //      never elaborates; the same shape in an
                    //      UNinstantiated MODULE binds, so it is not a
                    //      "definition view" rule -- residue R2)
                    //   module/interface NET or VAR in a default -> golden
                    //     BINDS and we do not (residue R1, population 0)
                    //   module PARAMETER / localparam in a default -> golden
                    //     leaves it BARE in a module and binds a folded
                    //     `constant` in a package; we fold the ref away
                    //     entirely (a ParamEmit family, residue R3)
                    // A LATER formal is not reachable: naming one in a default
                    // is not legal SV, the map is filled in declaration order,
                    // and the corpus census found ZERO such cells.
                    // THE ONE FENCE THE CORPUS ADDED, AND IT IS MEASURED, NOT
                    // GUESSED: a WILDCARD-IMPORT CLONE binds NOTHING in a
                    // default value.  MiniAmiq's golden holds both copies of
                    // the same text and disagrees with itself about them —
                    // `uvm_pkg::uvm_report` (the HOME copy) carries
                    // `vpiActual -> io_decl(severity)` on both its `severity`
                    // refs, and `svaunit_pkg::uvm_report` (the clone the
                    // wildcard import materialises) carries none, on either
                    // ref, in either view; SeqDriver says the same with
                    // `adpcm_pkg::uvm_report`.  Surelog's clone is a
                    // `clone_tree` copy made in the WRITE phase, so its refs
                    // were never on the importing component's
                    // `getLateBinding()` list and lateBinding never sees them.
                    // Our clone already leaves the ENUM CONSTANTS of the same
                    // expression bare, so this restores the clone to the one
                    // behaviour it already had rather than inventing a new one:
                    // 16 cells (MiniAmiq 4 + SeqDriver 4, x2 modes) that the
                    // corpus census caught as pristine-right -> patched-wrong.
                    NetMap noBind13;
                    bool savedCMNB13 = classMethodNoBind;
                    bool savedUSNB13 = unitSubNoBind9;
                    // THE IN-CLASS LISTING (in-body method, `extern`
                    // prototype): golden binds NOTHING in its default value.
                    bool inClass13 = classScope && !oob;
                    classMethodNoBind = inClass13;
                    // THE `$unit` REACH, AND IT WALKS OUT THROUGH ANY
                    // ENCLOSING CLASS (verifier arm a5 `gc5`).  Surelog never
                    // revisits the compilation unit with a symbol table, so a
                    // $unit-scope class's OUT-OF-BODY definition binds nothing
                    // either — golden leaves `gc5::gx_earlier`'s `a`, its
                    // `gx_call`'s `a` and its `gx_enumi`'s enum constant all
                    // BARE, while a class declared in a MODULE or a PACKAGE
                    // binds in its out-of-body definition (arm v2
                    // `m13::cm13::cx_earlier`, arm a2 `pa2::pc2::p_x`).  The
                    // one-level test this replaces read the SUBROUTINE's own
                    // parent scope, which for an out-of-body definition is the
                    // CLASS, so it missed every $unit class method.
                    bool unitSub13 = false;
                    {
                        const Scope* usc13 = sub.getParentScope();
                        while (usc13 &&
                               (usc13->asSymbol().kind ==
                                    SymbolKind::ClassType ||
                                usc13->asSymbol().kind ==
                                    SymbolKind::GenericClassDef))
                            usc13 = usc13->asSymbol().getParentScope();
                        unitSub13 = usc13 && usc13->asSymbol().kind ==
                                                 SymbolKind::CompilationUnit;
                    }
                    unitSubNoBind9 = unitSub13;
                    // THE MAP IS WITHHELD, not merely silenced, wherever
                    // golden binds nothing — because `classMethodNoBind`'s
                    // silence is LIFTED inside a call's argument list
                    // (§ classArgBind12: the bind gate reads
                    // `classMethodNoBind && classArgBindDepth12 == 0`), and a
                    // default value may hold a call.  Withholding the formals
                    // reproduces the pristine emitter cell for cell in exactly
                    // the places golden is bare:
                    //   * IN-CLASS listing — arm a3 measures SEVEN shapes that
                    //     the silence alone let through (`r3(a)`, `r3b(a,a)`,
                    //     `r3(r3(a))`, `r3(a+1)`, `helper(a)`, `int'(r3(a))`,
                    //     `(a>0)?r3(a):0`) plus the `extern` PROTOTYPE
                    //     listing's ELAB copy; a CONCAT argument (`r3({a,a})`)
                    //     and a SYSTEM call (`$bits(a+1)`) never opened the
                    //     window and were already right.
                    //   * `$unit` reach — see unitSub13 above.
                    //   * an IMPORT CLONE, and `importCopyTsInst` is the test
                    //     that names ALL THREE clone paths.  The shipped
                    //     `pkgImportCloneEmit` covers only the WILDCARD ones
                    //     (ParamEmit's `wpkg9` arm and
                    //     emitImportedPkgClassMethodClones); an EXPLICIT
                    //     single-name `import p::f;` re-emits through the same
                    //     emitTaskFuncs with `importCopyTsInst` set and
                    //     `pkgImportCloneEmit` FALSE, and golden leaves that
                    //     clone's default bare too (arm a4 `pe4::hf_earlier`,
                    //     arm a5 `pex5::hf_earlier` + `pex5::ht_earlier`).
                    bool noBindDv13 = inClass13 || unitSub13 ||
                                      pkgImportCloneEmit || importCloneEmit ||
                                      importCopyTsInst != nullptr;
                    // § formalDefaultNamedThroughFormal191 (r11u191,
                    // R11U191_REFFULL_OFF) — Surelog compiles a formal's
                    // default value with the io_decl as its parent and stores
                    // NO full name on the references in it (compileTfPortList
                    // -> compileExpression, no pexpr), so UHDM's
                    // ComputeFullName (BaseClass.cpp:100) derives each one from
                    // the parent chain, which runs through the io_decl: the
                    // formal's own name is a component (golden
                    // `uvm_pkg::uvm_report::verbosity::severity`,
                    // `work@top.f.b.a`, and the cast's ref_typespec
                    // `p::rep::verbosity`); ours joined the subroutine's name.
                    // The scope handed to the expression is therefore the
                    // FORMAL's full name (N0215 / N0229; grid
                    // tools/probe/r11u191dec/cases/F).
                    // A literal or a lone name has no reference BELOW the
                    // io_decl's direct child (a lone name already reads the
                    // chained name, f02 `int d = base`): those keep the
                    // pristine scope, and bytes.
                    std::string dvScope191 = fullName;
                    auto k191 = stripImplicitConv(*dv).kind;
                    if (!fullName.empty() && !arg->name.empty() &&
                        k191 != ExpressionKind::NamedValue &&
                        k191 != ExpressionKind::IntegerLiteral &&
                        k191 != ExpressionKind::UnbasedUnsizedIntegerLiteral &&
                        k191 != ExpressionKind::StringLiteral &&
                        k191 != ExpressionKind::RealLiteral &&
                        k191 != ExpressionKind::NullLiteral &&
                        r191TF("R11U191_REFFULL_OFF")) {
                        dvScope191 = joinRef(fullName, arg->name);
                        tr191TF("formalDefaultNamedThroughFormal191");
                    }
                    // § pkgParamDefaultIsRef747 — the subroutine's context,
                    // for this default only.
                    auto* savedTf747 = currentTf;
                    auto* savedSub747 = currentSubSym;
                    bool savedSCS747 = curSubClassScope9;
                    bool savedSOB747 = curSubOob9;
                    if (pkgDv747) {
                        currentTf = tf;
                        currentSubSym = &sub;
                        curSubClassScope9 = classScope;
                        curSubOob9 = oob;
                        if (!fullName.empty() && !arg->name.empty())
                            dvScope191 = joinRef(fullName, arg->name);
                        lawTrace(747, "§ pkgParamDefaultIsRef747",
                                 std::string(arg->name));
                    }
                    auto* de = emitExpr(*dv, nullptr, dvScope191,
                                        noBindDv13 ? noBind13 : dvFormals13);
                    currentTf = savedTf747;
                    currentSubSym = savedSub747;
                    curSubClassScope9 = savedSCS747;
                    curSubOob9 = savedSOB747;
                    classMethodNoBind = savedCMNB13;
                    unitSubNoBind9 = savedUSNB13;
                    // § formalRealDefaultRawValue30 — the io_decl half of
                    // § classPropRealInitRawValue29: a REAL formal default's
                    // vpiValue is the SOURCE TEXT, not a `%f` rendering of the
                    // double.  t40c reads golden REAL:1.5 / REAL:1.0e-9 /
                    // REAL:3.0 for `real`, `realtime` and `shortreal` alike,
                    // with and without an `input` keyword, always equal to the
                    // decompile — where the shared RealLiteral arm printed
                    // REAL:1.500000 and, for `1.0e-9`, REAL:0.000000.  Two UVM
                    // formals reach it and the r10uvm29iom projection (kind +
                    // name only) could not see either.  The negated spelling
                    // (`real r = -2.5`) is an operation whose operand golden
                    // and we already agree on, so only the bare literal moves.
                    if (de && de->UhdmType() == UHDM::uhdmconstant &&
                        ((UHDM::constant*)de)->VpiConstType() == vpiRealConst &&
                        stripImplicitConv(*dv).kind ==
                            ExpressionKind::RealLiteral) {
                        std::string rtx30 =
                            rawText(stripImplicitConv(*dv).sourceRange);
                        if (!rtx30.empty())
                            ((UHDM::constant*)de)->VpiValue("REAL:" + realLitValueBare514(rtx30));
                    }
                    // § pkgDefaultRefParentIsIoDecl747v (v11u747,
                    // R11V747_DVPARENT_OFF; cases tests/probe/v11u747repro) —
                    // the default § pkgParamDefaultIsRef747 keeps is emitted
                    // with no parent; golden parents the reference (and the
                    // operation it stands in) at the io_decl (lc747 u01:
                    // `ref_obj 'DEPTH' 16:41 ^io_decl 'd'`, `operation ''
                    // 24:39 ^io_decl 'w'`).  A folded constant stays
                    // unparented as golden's literal default is (u01 35:48).
                    if (de && pkgDv747 && !de->VpiParent() &&
                        de->UhdmType() != UHDM::uhdmconstant &&
                        fixOn(747, "R11V747_DVPARENT_OFF")) {
                        de->VpiParent(io);
                        lawTrace(747, "§ pkgDefaultRefParentIsIoDecl747v",
                                 std::string(arg->name));
                    }
                    if (de)
                        io->Expr((UHDM::expr*)de);
                }
            }
            // Bare implicit arg types ("input x;") get an unlocated typespec
            // created at the very end of the write phase.
            UHDM::typespec* ts = nullptr;
            bool bareImplicit = false;
            auto argTsyn = arg->getDeclaredType() ? arg->getDeclaredType()->getTypeSyntax()
                                                  : nullptr;
            if (argTsyn && argTsyn->kind == syntax::SyntaxKind::ImplicitType) {
                auto& its = argTsyn->as<syntax::ImplicitTypeSyntax>();
                if (its.dimensions.empty() && !its.signing.valid())
                    bareImplicit = true;
            }
            // A formal written with NO DATA TYPE — an ANSI bare name (task
            // put(message);), an ANSI direction-only port (f(input a)) or a
            // body-style `input a;` alike — gets NO typespec out of Surelog's
            // definition compile: CompileStmt builds one only from a
            // `paData_type` or a `paPacked_dimension`, and a bare formal has
            // neither.  It acquires one only when the constant evaluator
            // REACHES the subroutine and recompiles the formals
            // (§ bareFormalTsReached).  `signed`/`unsigned` alone is still no
            // data type (arm a4/k9: `input signed a;` in an unreached
            // function has no typespec either), so the reach test — not the
            // written spelling — is the whole rule.
            // ...unless the body REDECLARES the formal with a type (`input B;
            // integer B;`): that declaration is compiled whatever the
            // evaluator does, and the io_decl takes its typespec (TaskDecls'
            // uncalled task A — the branch that owns this is `redeclSym`
            // below, so only the decision to drop needs the test here).
            bool noDataType9 =
                argTsyn && argTsyn->kind == syntax::SyntaxKind::ImplicitType &&
                argTsyn->as<syntax::ImplicitTypeSyntax>().dimensions.empty();
            if (noDataType9)
                for (auto& mv9 : sub.members())
                    if (mv9.kind == SymbolKind::Variable &&
                        &mv9 != sub.returnValVar && !mv9.name.empty() &&
                        mv9.name == arg->name) {
                        noDataType9 = false;
                        break;
                    }
            if (noDataType9 && !bareFormalTsReached(sub)) {
                // § tfSigningOnlyFormalTyped664 (r11u664,
                // R11U664_TFSIGNING_OFF) — Surelog v1.96's definition compile
                // types a formal written with a signing keyword and no data
                // type (`input signed b;` in the body, `f(input signed b)`
                // in the header, `input unsigned b;`): the io_decl's
                // vpiTypedef is an unparented logic_typespec located at the
                // keyword, vpiSigned for `signed`, whether or not anything
                // calls the subroutine (procedural call, no call, a task, a
                // module's function, a generate-for's process).  A bare
                // formal (`input b;`) stays untyped, and a formal the
                // evaluator reaches keeps the base's road (pairs
                // tools/probe/r11u664repro CLAUSES, cases F; Surelog
                // TfPortSignedImplicit).
                // § tfSigningNoDirHeaderAbstains664v (v11u664,
                // R11V664_NODIRFORMAL_OFF) — a HEADER formal whose own
                // signing keyword stands without a direction keyword
                // (`f(input logic a0, signed b)`, `f(signed b)`) is not typed
                // at the keyword: golden gives it the previous formal's
                // typespec (or none when the previous one has none, or it is
                // first), so the law abstains there (pairs
                // tests/probe/v11u664repro/cases/F: h33 `input signed b` /
                // h19 `signed b`; h39 / h31 first in the list; residues
                // under tools/probe/v11u664repro/cases/F).  A follower with
                // no syntax of its own (`input signed b, c`) shares the
                // leader's type syntax and keeps the law; a follower of a
                // direction-less leader (`input logic a0, signed b, c`)
                // abstains with it (h37).
                bool noDirOwn664v = false;
                if (fixOn(664, "R11V664_NODIRFORMAL_OFF"))
                    if (argTsyn && argTsyn->parent &&
                        argTsyn->parent->kind == syntax::SyntaxKind::FunctionPort) {
                        auto& fp664 = argTsyn->parent->as<syntax::FunctionPortSyntax>();
                        noDirOwn664v = !fp664.direction.valid();
                        if (noDirOwn664v && argTsyn->kind == syntax::SyntaxKind::ImplicitType &&
                            argTsyn->as<syntax::ImplicitTypeSyntax>().signing.valid())
                            lawTrace(664, "§ tfSigningNoDirHeaderAbstains664v",
                                     fullName + sep + std::string(arg->name));
                    }
                if (argTsyn && argTsyn->kind == syntax::SyntaxKind::ImplicitType &&
                    argTsyn->as<syntax::ImplicitTypeSyntax>().signing.valid() &&
                    !noDirOwn664v && lawOn(664, "R11U664_TFSIGNING_OFF")) {
                    auto sg664 = argTsyn->as<syntax::ImplicitTypeSyntax>().signing;
                    lawTrace(664, "§ tfSigningOnlyFormalTyped664",
                             fullName + sep + std::string(arg->name));
                    // one object per declaration: `input signed b, c;`
                    // lists one logic_typespec for both (cases F f10)
                    auto*& lt664 =
                        tfSigningTs664()[{(const void*)argTsyn, (const void*)ios}];
                    if (!lt664) {
                        lt664 = s.MakeLogic_typespec();
                        setLoc(lt664, sg664.range());
                        if (sg664.kind == parsing::TokenKind::SignedKeyword)
                            lt664->VpiSigned(true);
                    }
                    auto* rt664 = s.MakeRef_typespec();
                    rt664->VpiFullName(fullName + sep + std::string(arg->name));
                    rt664->VpiParent(io);
                    rt664->Actual_typespec(lt664);
                    io->Typespec(rt664);
                }
                ios->push_back(io);
                if (!classScope)
                    funcMap[arg] = io;
                dvFormals13[arg] = io; // § formalDefaultBindsLikeBody13
                si.argTs.push_back({nullptr, nullptr});
                continue;
            }
            auto* rt = s.MakeRef_typespec();
            rt->VpiFullName(fullName + sep + std::string(arg->name));
            rt->VpiParent(io);
            // § tfArgScalarTdWriter223 (r11u223) — record an ANSI formal
            // whose data type is a bare type identifier (`UVM_FILE file`,
            // `input my_byte_t b`), with the identifier's range: the
            // design-final pass in UhdmExporter::exportDesign places the
            // formal's per-declaration scalar typedef copy there (law and
            // decode at that pass).  A DPI-imported or DPI-exported
            // subroutine is not recorded (its formal types take other
            // objects in golden: tfArgDpiNoWrite146v, § 153's export).
            if (argTsyn && argTsyn->kind == syntax::SyntaxKind::NamedType &&
                argTsyn->as<syntax::NamedTypeSyntax>().name->kind ==
                    syntax::SyntaxKind::IdentifierName &&
                !(sub.flags & MethodFlags::DPIImport) &&
                lawOn(223, "R11U223_SCALARTDTOK_OFF")) {
                bool ansi223 = false;
                for (auto q223 = arg->getSyntax(); q223; q223 = q223->parent) {
                    if (q223->kind == syntax::SyntaxKind::FunctionPort) {
                        ansi223 = true;
                        break;
                    }
                    if (q223->kind == syntax::SyntaxKind::PortDeclaration ||
                        q223->kind == syntax::SyntaxKind::FunctionDeclaration ||
                        q223->kind == syntax::SyntaxKind::TaskDeclaration)
                        break;
                }
                // § tfArgScalarTdExportFirst223 — a subroutine whose
                // `export "DPI-C"` declaration PRECEDES its definition in the
                // same scope keeps the typedef's LISTING object on its formal
                // in golden (the export's prototype takes the ports first,
                // § tfArgDpiExportFirstNoWrite153v's decode; grid cases/F
                // f21 before, f24 after, where golden writes the token).
                // Switch R11U223_SCALARTDEXP_OFF.
                // § tfArgScalarTdExportOwnTd226v (r11u226, switch
                // R11V226_EXPOWNTD_OFF; R11V226_OFF and R11U223_OFF drop it) —
                // golden keeps the LISTING object only when the formal's
                // typedef is declared in the SAME scope as the subroutine (a
                // package's own typedef, pass 223's f21, r11u226 F/f14); a
                // typedef reached through an import (a module or `$unit`
                // import, another package's typedef imported into the
                // subroutine's package) gets the token copy even when the
                // export precedes the definition (r11u226 F/f11, f13, f15,
                // f16, f17: golden 8:19-25 at the formal's type token).
                bool ownTd226 = true;
                if (fixOn(226, "R11V226_EXPOWNTD_OFF")) {
                    const auto& t226 = arg->getType();
                    ownTd226 = t226.isAlias() &&
                               t226.as<slang::ast::TypeAliasType>().getParentScope() ==
                                   sub.getParentScope();
                }
                if (ansi223 && lawOn(223, "R11U223_SCALARTDEXP_OFF"))
                    if (auto* sn223 = sub.getSyntax(); sn223 && sn223->parent) {
                        std::string_view fn223 = sub.name;
                        for (size_t i = 0; i < sn223->parent->getChildCount(); i++)
                            if (auto* c223 = sn223->parent->childNode(i);
                                c223 && c223->kind == syntax::SyntaxKind::DPIExport &&
                                c223->as<syntax::DPIExportSyntax>().name.valueText() ==
                                    fn223 &&
                                c223->sourceRange().start().buffer() ==
                                    sn223->sourceRange().start().buffer() &&
                                c223->sourceRange().start() < sn223->sourceRange().start()) {
                                if (ownTd226)
                                    ansi223 = false;
                                else
                                    lawTrace(226, "tfArgScalarTdExportOwnTd226v",
                                          std::string(sub.name) + " " +
                                              std::string(arg->name));
                            }
                    }
                if (ansi223)
                    formalTdTok223().push_back({rt, argTsyn->sourceRange()});
            }
            // § tfArgQualVecTdShared492 (r11u492) — record a formal whose data
            // type is written package-qualified (`zp::zb_t a`) and names a
            // typedef of a scalar or vector kind declared in that package: the
            // design-final pass in UhdmExporter::exportDesign binds it to the
            // typedef's elaborated object and moves that object to the last
            // ANSI writer's qualifier (law and decode at that pass).  A DPI
            // import, an import copy, an unpacked formal other than fixed-size
            // and a class-scope qualifier are not recorded.
            if (argTsyn && argTsyn->kind == syntax::SyntaxKind::NamedType &&
                argTsyn->as<syntax::NamedTypeSyntax>().name->kind ==
                    syntax::SyntaxKind::ScopedName &&
                !(sub.flags & MethodFlags::DPIImport) && !importCopyTsInst &&
                lawOn(492, "R11U492_QUALVECTD_OFF")) {
                auto& sn492 = argTsyn->as<syntax::NamedTypeSyntax>()
                                  .name->as<syntax::ScopedNameSyntax>();
                const Type* t492 = &arg->getDeclaredType()->getType();
                while (t492->kind == SymbolKind::FixedSizeUnpackedArrayType)
                    t492 = &t492->as<FixedSizeUnpackedArrayType>().elementType;
                if (sn492.left->kind == syntax::SyntaxKind::IdentifierName &&
                    sn492.right->kind == syntax::SyntaxKind::IdentifierName &&
                    sn492.separator.kind == parsing::TokenKind::DoubleColon &&
                    t492->kind == SymbolKind::TypeAlias)
                    if (auto* ps492 = t492->as<TypeAliasType>().getParentScope();
                        ps492 && ps492->asSymbol().kind == SymbolKind::Package &&
                        ps492->asSymbol().name ==
                            sn492.left->as<syntax::IdentifierNameSyntax>()
                                .identifier.valueText() &&
                        t492->name == sn492.right->as<syntax::IdentifierNameSyntax>()
                                          .identifier.valueText()) {
                        bool ansi492 = false;
                        for (auto q492 = argTsyn->parent; q492; q492 = q492->parent) {
                            if (q492->kind == syntax::SyntaxKind::FunctionPort) {
                                ansi492 = true;
                                break;
                            }
                            if (q492->kind == syntax::SyntaxKind::PortDeclaration ||
                                q492->kind == syntax::SyntaxKind::FunctionDeclaration ||
                                q492->kind == syntax::SyntaxKind::TaskDeclaration)
                                break;
                        }
                        qualVecTd492().push_back(
                            {rt, (const void*)argTsyn, (const void*)t492, ansi492});
                    }
            }
            // A PACKAGE subroutine's formal typespecs are resolved in the
            // package's scope, so every one of them — including the fresh
            // per-formal typedef CLONES the branches below mint — carries the
            // package as vpiInstance.  The shared-typespec branch at the end
            // already stamped its own; these clone branches did not
            // (PackedUnpackedIo).
            // § pkgClassFormalCloneInst18 — and a package CLASS METHOD's
            // per-formal typedef clone carries the SAME instance the method's
            // shared-typespec formals already take (`tsInst`, the out-of-body
            // home package).  The clone branches skipped it because the guard
            // read `!pkgScope || classScope`, so every `uvm_bitstream_t` /
            // `uvm_reg_data_t` formal clone in a UVM class method came out
            // with a null vpiInstance where golden names the package — 524
            // first-fails on SeqDriver alone, and the row is invisible until
            // the range agrees (Compare stops at the first difference).
            auto stampPkgFormalTs = [&](UHDM::typespec* t0) {
                if (!t0 || !pkgScope)
                    return;
                UHDM::instance* inst0 =
                    classScope ? tsInst : (UHDM::instance*)m;
                // An IN-BODY class method has `tsInst` deliberately null (its
                // SHARED formal typespecs carry no instance) — but its
                // per-declaration CLONES still name the enclosing package, of
                // the view being emitted (t28 `C28::m28`).
                if (!inst0 && classScope)
                    for (auto sc0 = sub.getParentScope(); sc0;
                         sc0 = sc0->asSymbol().getParentScope())
                        if (sc0->asSymbol().kind == SymbolKind::Package) {
                            auto& hm0 = pkgEmitTopView ? pkgTopMap : pkgDefMap;
                            if (auto hit0 =
                                    hm0.find((const void*)&sc0->asSymbol());
                                hit0 != hm0.end())
                                inst0 = (UHDM::instance*)hit0->second;
                            break;
                        }
                if (!inst0)
                    return;
                if (pkgTopEmit && defPassOwnedTs.count(t0))
                    return;
                t0->Instance(importCopyTsInst ? importCopyTsInst : inst0);
                stampElemTsInstance(t0, (UHDM::instance*)t0->Instance());
            };
            // A formal REDECLARED in the function body with an explicit type
            // (input [4:0] r; reg [4:0] r; / input x; integer x;) — Surelog
            // binds the io_decl's actual typespec to the REDECLARATION's type
            // object (at the redecl span), not the port's own declared type.
            // The redecl is a direct body Variable member sharing the name;
            // a block-nested shadow (begin:s integer r) is NOT a redecl.
            const Symbol* redeclSym = nullptr;
            for (auto& mv : sub.members()) {
                if (mv.kind != SymbolKind::Variable || &mv == sub.returnValVar ||
                    mv.name.empty() || mv.name == "this" ||
                    mv.name != arg->name)
                    continue;
                redeclSym = &mv;
                break;
            }
            // An UNPACKED array's io_decl typespec is its ELEMENT type — the
            // unpacked dims live on the io_decl's own Ranges — so the packed
            // form the branches below build from is the type with those
            // wrappers stripped (`sha_word_t [7:0] hh_ii [16:0]`).
            const Type* formalPkTy = nullptr;
            if (auto adt5 = arg->getDeclaredType()) {
                formalPkTy = &adt5->getType();
                while (formalPkTy->getCanonicalType().kind ==
                       SymbolKind::FixedSizeUnpackedArrayType)
                    formalPkTy = &formalPkTy->getCanonicalType()
                                      .as<FixedSizeUnpackedArrayType>()
                                      .elementType;
            }
            // § oobParamClassTypeParamFormalUnsupported31 — the OUT-OF-BODY
            // definition's formal written as one of the class's own TYPE
            // PARAMETERS.  Only the KIND and the NAME move: the instance is
            // the package the CLASS is declared in (`oobDeclPkg31`; `tsInst`
            // is the fallback outside a package, and is the clone target, not
            // the declaring package, in a clone pass).  Reach: 210 rows on the
            // UVM-4, all four tests (`uvm_sequencer`'s REQ/RSP methods, every
            // view).  See the lambda for the matrix and the two open cells.
            std::string_view oobTp31 =
                oob ? oobClassTypeParamName31(argTsyn)
                    : (unitOobFn402 ? unitClsTdName410(argTsyn, member)
                                    : std::string_view{});
            // § classTypeParamTdGroupLastWins33c — see the lambda for the law.
            // IN-BODY only: every measured cell is, and an out-of-body formal
            // written as a type parameter is already owned by
            // § oobParamClassTypeParamFormalUnsupported31 above.
            const Type* grpKey33c = oob ? nullptr : tpGroupKey33c(argTsyn);
            // § dpiImportFormalListingTd33 / § dpiImportCopyFormalUnsupported33
            //
            // A **DPI IMPORT**'s formal typed by a typedef declared in the
            // SAME package binds the package's ELABORATED typedef LISTING
            // object — the qualified `p::t` one — where the identical formal
            // of a plain SV subroutine takes a fresh per-declaration BARE
            // clone.  Pass 32 decoded the shape and proved the fix cannot be
            // a LAW-S guard (the io_decl never holds the listing object by
            // the time LAW S runs, because the clone arms below run first);
            // this is the emission site the note there points at.
            //
            // `t43a` reads every cell off one golden, both directions:
            //   FIRES   `import "DPI-C" context function int dv_lit(string,
            //           v_t)` in p43v -> `logic_typespec 'p43v::v_t'`, and
            //           the same for a `bit` typedef, an UNRANGED `int`
            //           typedef and an ALIAS-OF-ALIAS; `context` is
            //           irrelevant (`dv_np`) and so is function-vs-task
            //           (`import "DPI-C" context task dv_task`) — UVM's own
            //           counter-example `uvm_hdl_force_time` is a plain SV
            //           TASK, not a DPI import, and golden leaves its
            //           identical formal bare, which is what pins the
            //           predicate on DPI-ness alone.
            //   OBJECT  the ELABORATED listing, in EVERY view (the home
            //           package's own DEF listing included).  With importers
            //           that object is the shared second-generation clone
            //           whose vpiInstance the last importer owns
            //           (§ pkgImportAggCloneLastWriter32 / the `otherTds`
            //           arm) — golden's `@p43b`, and UVM's `@adpcm_pkg`
            //           where we said `@uvm_pkg`.  p43n, which NOBODY
            //           imports, is the cell that says the pointer is
            //           `pkgTopTypedefTs` and not "the last importer's
            //           copy": golden binds `p43n::n_t`@p43n!top there.
            //   NOT     a typedef imported from ANOTHER package (`dx_lit` in
            //           p43x over p43v's `v_t` -> a bare clone, exactly like
            //           its plain-function control), a DPI import inside a
            //           MODULE (`dm_lit`), and an ENUM/STRUCT typedef, which
            //           degrades to `unsupported_typespec` named as written
            //           in the DEF view of its own package but binds the
            //           shared listing object in the ELAB view — a
            //           view-asymmetry with ZERO reach in UVM, left unmodelled
            //           (pass 32 recorded the same cell off t41b).
            //
            // The IMPORT COPY is the other half: a wildcard/explicit import
            // clone of a DPI import degrades EVERY typedef formal to an
            // `unsupported_typespec` named as written, instanced at the home
            // package (the ordinary `importCopyTsInst`), while the copies of
            // plain subroutines keep their clones and their shared aggregate
            // listings.  A builtin-typed formal (`string path`) is untouched
            // on both halves.
            // § classScopedTdImportCopyUnsupported36 — the same degradation
            // for a formal typed by the class's OWN class-scope typedef,
            // inside a wildcard-import CLONE.
            //
            // The row only exists because a class method DEFINED OUT OF BODY
            // is a PACKAGE-scope item, so an importer clones it as a package
            // subroutine — and in that copy `this_type` has no class scope to
            // resolve against.  `t48c` reads the cell and its control off one
            // golden: `c50::m50(k50_t key, this_type lib)` declared `extern
            // static` and defined out of body, wildcard-imported by `aa50`,
            //   DEFPKG  aa50::::c50::m50 io1  unsupported_typespec 'this_type'
            //                                 @home50!TOP
            //   ELABPKG aa50::::c50::m50 io1  the same, a second object
            //   DEFPKG  aa50::::c50::m50 io0  int_typespec 'k50_t'@home50!TOP
            //                                 (the CONTROL: an ordinary
            //                                 package typedef does NOT
            //                                 degrade in the same body)
            // while every non-clone view — the home's own out-of-body copy,
            // the class views, the module views — keeps the class_typespec
            // § classKeyTsScopeOwner35 gives it.  SeqDriver's
            // `uvm_sequence_library::m_check(uvm_object_wrapper, this_type)`
            // is the identical shape, and its 2 rows are the last of the
            // io_decl typespec residue.
            const slang::ast::TypeAliasType* clsTdCopyUnsup36 = nullptr;
            if (importCopyTsInst && arg->getDeclaredType()) {
                const auto& fty36 = arg->getDeclaredType()->getType();
                if (fty36.kind == SymbolKind::TypeAlias)
                    if (auto* ps36 =
                            fty36.as<TypeAliasType>().getParentScope();
                        ps36 &&
                        (ps36->asSymbol().kind == SymbolKind::ClassType ||
                         ps36->asSymbol().kind == SymbolKind::GenericClassDef))
                        clsTdCopyUnsup36 = &fty36.as<TypeAliasType>();
            }
            const slang::ast::TypeAliasType* dpiTd33 = nullptr;
            UHDM::typespec* dpiListingTs33 = nullptr;
            bool dpiCopyUnsup33 = false;
            if (sub.flags.has(MethodFlags::DPIImport) && arg->getDeclaredType())
                if ((dpiTd33 =
                         pkgHomedTdAlias18(arg->getDeclaredType()->getType()))) {
                    if (importCopyTsInst)
                        dpiCopyUnsup33 = true;
                    else if (pkgScope && !classScope &&
                             dpiTd33->getParentScope() == sub.getParentScope()) {
                        // The ELABORATED listing does not exist yet in the DEF
                        // pass (packages are emitted def-view first), so bind
                        // the def object now and re-point at the drain — the
                        // same two-step `pkgForeignTsTopFixups` already runs
                        // for a foreign package typedef.
                        auto t33 = pkgTopTypedefTs.find((const void*)dpiTd33);
                        UHDM::typespec* cand33 =
                            t33 != pkgTopTypedefTs.end() ? t33->second
                                                         : nullptr;
                        if (!cand33)
                            if (auto d33 = typedefTs.find(
                                    (const slang::ast::Type*)dpiTd33);
                                d33 != typedefTs.end())
                                cand33 = d33->second;
                        if (cand33)
                            switch (cand33->UhdmType()) {
                                // The LAW-S scalar/vector kind set: the
                                // aggregate ones take the DEF-view
                                // degradation above and are not modelled.
                                case UHDM::uhdmlogic_typespec:
                                case UHDM::uhdmbit_typespec:
                                case UHDM::uhdmint_typespec:
                                case UHDM::uhdminteger_typespec:
                                case UHDM::uhdmbyte_typespec:
                                case UHDM::uhdmshort_int_typespec:
                                case UHDM::uhdmlong_int_typespec:
                                    dpiListingTs33 = cand33;
                                    break;
                                default:
                                    break;
                            }
                    }
                }
            if (dpiCopyUnsup33 || clsTdCopyUnsup36) {
                auto* uts33 = s.MakeUnsupported_typespec();
                uts33->VpiName(dpiCopyUnsup33 ? dpiTd33->name
                                              : clsTdCopyUnsup36->name);
                if (argTsyn)
                    setLoc(uts33, argTsyn->sourceRange());
                ts = uts33;
                stampPkgFormalTs(ts);
                // ...and, like every other clone typespec, it re-points at the
                // ELABORATED home package once both views exist.
                if (importCopyTsCollect)
                    importCopyTsCollect->push_back((UHDM::typespec*)ts);
                rt->Actual_typespec(ts);
            }
            else if (dpiListingTs33) {
                // NO stamp: this object's vpiInstance belongs to the listing
                // law, and re-stamping it here is exactly the inversion
                // § importCopyAggFormalOwnCopy32 had to undo.  LAW S must
                // leave it alone too — hence the marker.
                ts = dpiListingTs33;
                rt->Actual_typespec(ts);
                dpiListingIoRt33.insert(rt);
                if (!pkgTopEmit)
                    pkgForeignTsTopFixups.emplace_back(rt, dpiTd33);
            }
            else if (!oobTp31.empty()) {
                auto* uts31 = s.MakeUnsupported_typespec();
                uts31->VpiName(oobTp31);
                if (argTsyn)
                    setLoc(uts31, argTsyn->sourceRange());
                if (auto* ui31 = oobDeclPkg31 ? oobDeclPkg31 : tsInst)
                    uts31->Instance(ui31);
                ts = uts31;
                rt->Actual_typespec(ts);
            }
            // § baseClassTypeParamFormalUnsupported34 /
            // § classScopedTdFormalUnsupported34 — the same catch-all for a
            // written name the class's own data-type table cannot answer.
            // NO vpiInstance on either (t46a, every cell), and a fresh
            // object per declaration.
            else if (auto btp34 = baseTypeParamName34(argTsyn); !btp34.empty()) {
                auto* uts34 = s.MakeUnsupported_typespec();
                uts34->VpiName(btp34);
                if (argTsyn)
                    setLoc(uts34, argTsyn->sourceRange());
                ts = uts34;
                rt->Actual_typespec(ts);
            }
            else if (auto csn34 = classScopedUnsupName34(argTsyn);
                     !csn34.empty()) {
                auto* uts34 = s.MakeUnsupported_typespec();
                uts34->VpiName(csn34);
                if (argTsyn)
                    setLoc(uts34, argTsyn->sourceRange());
                // § clsScopeFormalQualSpan234 (r11u234, map 15 N0117 on
                // uvm_resource_pool's `uvm_resource_types::rsrc_q_t rq`) —
                // without a direction keyword compileTfPortList locates the
                // formal's typespec at the data type node's FIRST child, the
                // class-scope qualifier `cls::` (CompileStmt.cpp, `type =
                // fC->Child(tf_data_type)`; the rule § tfArgQualOutsideWriter176
                // reads for a package qualifier): golden 16625:35-16625:55
                // where ours spanned the whole name to 16625:63; with a
                // direction the data type is the whole name (grid cases/U u01
                // u05, u02 `input` already whole).  Switch
                // R11U234_CLSQUALSPAN_OFF.
                if (argTsyn && argTsyn->kind == syntax::SyntaxKind::NamedType &&
                    argTsyn->parent &&
                    argTsyn->parent->kind == syntax::SyntaxKind::FunctionPort &&
                    !argTsyn->parent->as<syntax::FunctionPortSyntax>().direction.valid() &&
                    lawOn(234, "R11U234_CLSQUALSPAN_OFF"))
                    if (auto& qn234 = *argTsyn->as<syntax::NamedTypeSyntax>().name;
                        qn234.kind == syntax::SyntaxKind::ScopedName &&
                        qn234.as<syntax::ScopedNameSyntax>().separator.kind ==
                            parsing::TokenKind::DoubleColon) {
                        auto& sn234 = qn234.as<syntax::ScopedNameSyntax>();
                        setLoc(uts34, SourceRange(sn234.left->sourceRange().start(),
                                                  sn234.separator.range().end()));
                        lawTrace(234, "clsScopeFormalQualSpan234", csn34);
                    }
                ts = uts34;
                rt->Actual_typespec(ts);
            }
            else if (redeclSym) {
                ts = makeTypespec(*redeclSym);
                rt->Actual_typespec(ts);
            }
            else if (bareImplicit) {
                pendingIoTs.push_back({rt, argTsyn});
            }
            // § tdListingFormalAsWritten33 — see the lambda for the law.  Only
            // the AGGREGATE/CLASS listing kinds are bound here: those are the
            // ones golden SHARES, so binding the listing object is the whole
            // fix.  A vector/scalar typedef takes a per-declaration CLONE
            // instead (t44a's `f_pv`: golden mints a fresh `'v44_t'` for the
            // type-parameter formal, a different object from the control's) —
            // rebuilding that clone from a type the syntax does not name is a
            // different job and has no measured UVM reach, so it is left.
            else if (auto* tdl34 = writtenPkgTdListingTs34(argTsyn, rt)) {
                ts = tdl34;
                rt->Actual_typespec(ts);
            }
            // § classTypeParamTdGroupLastWins33c, the SHARE half: every formal
            // after the first in a group binds the object the first one built.
            // (The NAME half is applied once the object exists, just before
            // `io->Typespec` below — the group's first formal may be written
            // as any member, not necessarily as the winning typedef.)
            else if (grpKey33c && tpGroupTs33c.count(grpKey33c)) {
                ts = tpGroupTs33c[grpKey33c];
                rt->Actual_typespec(ts);
            }
            else if (formalPkTy &&
                     formalPkTy->getCanonicalType().kind ==
                         SymbolKind::PackedArrayType &&
                     [&]() -> bool {
                         // A PACKED ARRAY over a vector typedef (word [1:0] w).
                         auto& at0 = *formalPkTy;
                         if (at0.kind != SymbolKind::PackedArrayType)
                             return false;
                         auto& el0 = at0.as<PackedArrayType>().elementType;
                         return el0.kind == SymbolKind::TypeAlias &&
                                typedefTs.count(&el0) &&
                                typedefTs[&el0]->UhdmType() ==
                                    UHDM::uhdmlogic_typespec;
                     }()) {
                // The formal ts spans type..dims: a logic_typespec whose
                // Elem_typespec (bare ref) is a fresh NAMED typedef clone
                // (Typedef_alias -> shared) and whose Ranges hold the ARRAY
                // dims (UINT bounds at the source dim spans).
                auto& at0 = *formalPkTy;
                auto& el0 = at0.as<PackedArrayType>().elementType;
                auto& elAlias = el0.as<TypeAliasType>();
                const syntax::SyntaxNode* targetSyn = nullptr;
                if (auto asyn = elAlias.getSyntax())
                    if (asyn->kind == syntax::SyntaxKind::TypedefDeclaration)
                        targetSyn = asyn->as<syntax::TypedefDeclarationSyntax>().type;
                bypassTypedefShare = true;
                auto* cl = makeTypespec(elAlias, targetSyn);
                bypassTypedefShare = false;
                cl->VpiName(elAlias.name);
                auto* art = s.MakeRef_typespec();
                art->VpiFullName(elAlias.name);
                art->VpiParent(cl);
                art->Actual_typespec(typedefTs[&el0]);
                ((UHDM::logic_typespec*)cl)->Typedef_alias(art);

                auto* outer = s.MakeLogic_typespec();
                SourceLocation tStart = arg->location;
                if (auto tsn0 = arg->getDeclaredType()->getTypeSyntax())
                    tStart = tsn0->sourceRange().start();
                std::vector<DimSpan> spans;
                if (tStart < arg->location)
                    spans = scanDimSpans(
                        std::string(rawText(SourceRange(tStart, arg->location))),
                        tStart);
                SourceLocation tEnd = arg->location;
                if (!spans.empty())
                    tEnd = spans.back().range.end();
                setLoc(outer, SourceRange(tStart, tEnd));
                std::vector<ConstantRange> arrRanges;
                for (const Type* t2 = formalPkTy;
                     t2->getCanonicalType().kind == SymbolKind::PackedArrayType;) {
                    arrRanges.push_back(
                        t2->getCanonicalType().as<PackedArrayType>().range);
                    t2 = &t2->getCanonicalType().as<PackedArrayType>().elementType;
                    if (t2->kind == SymbolKind::TypeAlias)
                        break;
                }
                auto* rvec = s.MakeRangeVec();
                for (size_t ri = 0; ri < arrRanges.size(); ri++) {
                    auto* r = s.MakeRange();
                    r->VpiParent(outer);
                    const DimSpan* ds = ri < spans.size() ? &spans[ri] : nullptr;
                    if (ds)
                        setLoc(r, ds->range);
                    auto mkB = [&](int64_t v, const SourceRange* loc) -> UHDM::expr* {
                        auto* c = s.MakeConstant();
                        std::string digits = std::to_string(v);
                        c->VpiDecompile(digits);
                        c->VpiSize(64);
                        c->VpiValue("UINT:" + digits);
                        c->VpiConstType(vpiUIntConst);
                        c->VpiParent(r);
                        if (loc)
                            setLoc(c, *loc);
                        return c;
                    };
                    r->Left_expr(mkB(arrRanges[ri].left, ds ? &ds->left : nullptr));
                    r->Right_expr(mkB(arrRanges[ri].right, ds ? &ds->right : nullptr));
                    rvec->push_back(r);
                }
                outer->Ranges(rvec);
                auto* ert = s.MakeRef_typespec();
                ert->VpiParent(outer);
                ert->Actual_typespec(cl);
                outer->Elem_typespec(ert);
                stampPkgFormalTs(cl);
                ts = outer;
                stampPkgFormalTs(ts);
                rt->Actual_typespec(ts);
            }
            else if (arg->getDeclaredType()->getType().kind == SymbolKind::TypeAlias &&
                     typedefTs.count(&arg->getDeclaredType()->getType()) &&
                     typedefTs[&arg->getDeclaredType()->getType()]->UhdmType() ==
                         UHDM::uhdmlogic_typespec) {
                // A typedef'd formal gets a fresh NAMED clone at the formal's
                // type token, with a Typedef_alias ref to the shared typedef.
                auto& at = arg->getDeclaredType()->getType();
                const syntax::SyntaxNode* targetSyn = nullptr;
                if (auto asyn = at.as<TypeAliasType>().getSyntax())
                    if (asyn->kind == syntax::SyntaxKind::TypedefDeclaration)
                        targetSyn = asyn->as<syntax::TypedefDeclarationSyntax>().type;
                bypassTypedefShare = true;
                // § pkgTdRangeViewFold18 — the clone's packed RANGE follows
                // the LISTING of the view it belongs to: symbolic only in the
                // typedef's home package DEF listing, folded everywhere else.
                bool savedTf18 = tfContext, savedNb18 = tdCloneRefNoBind18;
                if (auto* hta18 = pkgHomedTdAlias18(at)) {
                    tfContext = pkgTdOwnDefView(*hta18);
                    tdCloneRefNoBind18 = true;  // § pkgTdCloneRefNoBind18
                }
                // § modTdRetCloneSymbolic20 — the FORMAL half.  § tfFormalTs
                // records that "a task/function FORMAL's own typespec has its
                // range bound folded like a module one (the return type and
                // body locals do not)"; that law was measured on a formal
                // that WRITES its own range.  A formal typed by a MODULE-LOCAL
                // typedef inherits the TYPEDEF's clone rule instead and keeps
                // the bound SYMBOLIC — pz20.sv holds both spellings side by
                // side (`theta(box_t st)` vs `phi(logic [W-1:0] v)`).
                // Corpus: def:work@prim_keccak, `theta(box_t state)` :120:40.
                else if (at.kind == SymbolKind::TypeAlias)
                    tfContext = true;
                ts = makeTypespec(*arg, targetSyn);
                tdCloneRefNoBind18 = savedNb18;
                tfContext = savedTf18;
                bypassTypedefShare = false;
                ts->VpiName(at.name);
                if (argTsyn)
                    setLoc((UHDM::BaseClass*)ts, argTsyn->sourceRange());
                // § tfFormalTdCloneFile196 (r11u196, R11U196_FORMALCLONEFILE_OFF;
                // MiniAmiq #1694 / #1858 / #2014 / #2546, SeqDriver #1677 /
                // #1841 / #1997 / #2529) — the per-formal clone of a vector /
                // scalar typedef is compiled AT the formal's type token
                // (compileTfPortList's populateCoreMembers(type, type, ts)
                // writes vpiFile with the span), so it files at the formal's
                // file: golden `uvm_bitstream_t` uvm_misc.svh 483:42-483:57,
                // where ours kept the typedef's uvm_object_globals.svh (setLoc
                // fills only an EMPTY file, and makeTypespec had filed the
                // clone at the typedef).  Grid tests/probe/r11u196repro/cases/SF.
                if (argTsyn && lawOn(196, "R11U196_FORMALCLONEFILE_OFF"))
                    if (auto st196 = argTsyn->sourceRange().start();
                        st196 != SourceLocation::NoLocation)
                        if (auto f196 = fullFilePath(st196);
                            !f196.empty() && f196 != ts->VpiFile()) {
                            ts->VpiFile(f196);
                            lawTrace(196, "tfFormalTdCloneFile196", std::string(at.name));
                        }
                auto* mainTs = typedefTs[&at];
                // ...and the ALIAS half of the same law: the clone points at
                // the LISTING OBJECT OF ITS OWN VIEW.  typedefTs holds the DEF
                // listing, which is the right target only in the typedef's
                // home package DEF view; every folded view aliases the
                // ELABORATED listing (§ pkgTdRangeViewFold18).  Doing only the
                // range half leaves a folded clone pointing at a symbolic
                // listing, which Compare walks straight into.
                if (auto* hta18 = pkgHomedTdAlias18(at))
                    if (!pkgTdOwnDefView(*hta18))
                        if (auto t18 = pkgTopTypedefTs.find((const void*)hta18);
                            t18 != pkgTopTypedefTs.end() && t18->second)
                            mainTs = t18->second;
                auto* art = s.MakeRef_typespec();
                art->VpiFullName(at.name);
                art->VpiParent(ts);
                art->Actual_typespec(mainTs);
                ((UHDM::logic_typespec*)ts)->Typedef_alias(art);
                stampPkgFormalTs(ts);
                rt->Actual_typespec(ts);
            }
            // An UNPACKED array over a vector typedef (sha_word_t ww [16:0])
            // gets the same NAMED per-formal clone: the io_decl's typespec is
            // the ELEMENT type (its unpacked dims live on the io_decl's own
            // Ranges), so the shared-typespec fallback below would leave it
            // anonymous (PackedUnpackedIo).  EVERY unpacked array shape does
            // it, not just the fixed-size one — a dynamic (`ref bt a[]`),
            // queue or associative formal names its element typespec too, and
            // a `bit`-based typedef mints a bit_typespec where a `logic`-based
            // one mints a logic_typespec (both carry Typedef_alias, which
            // lives on the typespec base class).  Measured on the UVM corpus:
            // 225 io_decl element typespecs golden names and we left bare.
            else if (unpackedTdElem9(arg->getDeclaredType()->getType(),
                                     typedefTs) != nullptr) {
                const Type* e0 =
                    unpackedTdElem9(arg->getDeclaredType()->getType(), typedefTs);
                auto& elAl0 = e0->as<TypeAliasType>();
                const syntax::SyntaxNode* targetSyn0 = nullptr;
                if (auto asyn0 = elAl0.getSyntax())
                    if (asyn0->kind == syntax::SyntaxKind::TypedefDeclaration)
                        targetSyn0 =
                            asyn0->as<syntax::TypedefDeclarationSyntax>().type;
                bypassTypedefShare = true;
                // § pkgTdRangeViewFold18, the ELEMENT half (pass 19).  A bare
                // alias formal (the arm above) already follows the view law;
                // an UNPACKED ARRAY over that same alias inherits the typedef's
                // packed range through its element and must follow it too —
                // `ref uvm_reg_addr_t addr[]` in uvm_mem::get_addresses is the
                // measured case, 33 io_decl/Stmt rows on BuildUVMPkg alone.
                bool savedTf19 = tfContext, savedNb19 = tdCloneRefNoBind18;
                if (auto* eta19 = pkgHomedTdAlias18(*e0)) {
                    tfContext = pkgTdOwnDefView(*eta19);
                    tdCloneRefNoBind18 = true;  // § pkgTdCloneRefNoBind18
                }
                ts = makeTypespec(elAl0, targetSyn0);
                tdCloneRefNoBind18 = savedNb19;
                tfContext = savedTf19;
                bypassTypedefShare = false;
                ts->VpiName(elAl0.name);
                if (argTsyn)
                    setLoc((UHDM::BaseClass*)ts, argTsyn->sourceRange());
                // § tfFormalTdCloneFile196 — the unpacked-array formal's
                // element clone, the same compile at the type token.
                if (argTsyn && lawOn(196, "R11U196_FORMALCLONEFILE_OFF"))
                    if (auto st196 = argTsyn->sourceRange().start();
                        st196 != SourceLocation::NoLocation)
                        if (auto f196 = fullFilePath(st196);
                            !f196.empty() && f196 != ts->VpiFile()) {
                            ts->VpiFile(f196);
                            lawTrace(196, "tfFormalTdCloneFile196", std::string(elAl0.name));
                        }
                auto* art0 = s.MakeRef_typespec();
                art0->VpiFullName(std::string(elAl0.name));
                art0->VpiParent(ts);
                UHDM::typespec* elMain19 = typedefTs[e0];
                // ...and the ALIAS half: the element clone aliases the LISTING
                // OBJECT OF ITS OWN VIEW, or Compare walks from a folded clone
                // straight into the symbolic def listing.
                if (auto* eta19 = pkgHomedTdAlias18(*e0))
                    if (!pkgTdOwnDefView(*eta19))
                        if (auto e18 = pkgTopTypedefTs.find((const void*)eta19);
                            e18 != pkgTopTypedefTs.end() && e18->second)
                            elMain19 = e18->second;
                art0->Actual_typespec(elMain19);
                ((UHDM::typespec*)ts)->Typedef_alias(art0);
                stampPkgFormalTs(ts);
                rt->Actual_typespec(ts);
            }
            else {
                tfContext = true;
                // ONE tf-context range Surelog FOLDS: a BODY-style (non-ANSI)
                // io declaration that names an explicit data type —
                // `input reg [WIDTH_A-1:0] s;` lands as an INT constant at the
                // bound's left-operand token, in every home (module fn, task,
                // package fn, cross-package bound) and for literal-only,
                // localparam and overridable-param bounds alike. Everything
                // else in a subroutine keeps the symbolic op tree: the return
                // type, every body local, an IMPLICIT-type body io
                // (`input [SIZE-1:0] state;` — FSMFunction) and EVERY
                // ANSI-header formal (`f(logic [16-1:0] op)` — UnionCast).
                // Measured on an 11-way golden matrix over one source.
                bool bodyIoTyped9 =
                    argTsyn && argTsyn->kind != syntax::SyntaxKind::ImplicitType;
                if (bodyIoTyped9) {
                    bool bodyIo9 = false;
                    for (auto q = arg->getSyntax(); q; q = q->parent) {
                        if (q->kind == syntax::SyntaxKind::FunctionPort)
                            break;
                        if (q->kind == syntax::SyntaxKind::PortDeclaration) {
                            bodyIo9 = true;
                            break;
                        }
                        if (q->kind == syntax::SyntaxKind::FunctionDeclaration ||
                            q->kind == syntax::SyntaxKind::TaskDeclaration)
                            break;
                    }
                    bodyIoTyped9 = bodyIo9;
                }
                tfFormalTs = bodyIoTyped9;
                tfTypeScope = pkgScope ? sub.getParentScope() : nullptr;
                // § impCloneDeclRangeNoBind200, SITE 1 of 2 — the FORMAL.
                // The corpus head lives here (uvm-1.2 uvm_globals.svh:434
                // `function string uvm_bits_to_string(logic
                // [UVM_LARGE_STRING:0] str)` cloned into adpcm_pkg /
                // svaunit_pkg).  Not the return: the clone lists the HOME's
                // return variable, which was bound before the clone existed.
                impCloneDeclRangeNoBind200 = pkgImportCloneEmit;
                ts = sharedTypespec(*arg, ioTs);
                impCloneDeclRangeNoBind200 = false;
                tfTypeScope = nullptr;
                tfFormalTs = false;
                tfContext = false;
                // A formal typed by an IMPORTED package typedef binds THIS
                // package's import CLONE, not the home object: the stamp
                // below would otherwise move the home typedef's vpiInstance
                // to the importing package (rp32 riscv_isa_pkg::isa_t as the
                // riscv_isa_i_pkg enc32/dec32 formal).
                if (pkgScope && !classScope)
                    if (auto adt0 = arg->getDeclaredType();
                        adt0 && adt0->getType().kind == SymbolKind::TypeAlias)
                        if (auto ic0 = pkgImportCloneTs.find(&adt0->getType());
                            ic0 != pkgImportCloneTs.end() && ic0->second &&
                            ic0->second != ts)
                            ts = ic0->second;
                // ...and the ELABORATED view's formals bind that view's
                // typedef listing object (see the return above).
                if (pkgTopEmit && ts)
                    for (auto& [sym0, tsp0] : typedefTs)
                        if (tsp0 == ts) {
                            if (auto t0 =
                                    pkgTopTypedefTs.find((const void*)sym0);
                                t0 != pkgTopTypedefTs.end() && t0->second)
                                ts = t0->second;
                            break;
                        }
                // DIRECTIONLESS explicit-keyword arg types anchor at the
                // keyword token only (ranges keep their own spans); formals
                // with a direction keyword keep the whole type span.
                bool hasDir = false;
                for (auto q = arg->getSyntax(); q; q = q->parent) {
                    if (q->kind == syntax::SyntaxKind::FunctionPort) {
                        hasDir = q->as<syntax::FunctionPortSyntax>().direction.valid();
                        break;
                    }
                    // Body-style io declarations (input reg [2:0] x;) always
                    // carry a direction keyword.
                    if (q->kind == syntax::SyntaxKind::PortDeclaration) {
                        hasDir = true;
                        break;
                    }
                    if (q->kind == syntax::SyntaxKind::FunctionDeclaration)
                        break;
                }
                if (!hasDir && argTsyn && argTsyn->kind != syntax::SyntaxKind::ImplicitType) {
                    // A SIGNING keyword (int unsigned SRC) is outside the
                    // formal's typespec span too — Surelog anchors it on the
                    // base keyword alone (ArrayExprFuncArg).
                    if (auto* its2 = argTsyn->as_if<syntax::IntegerTypeSyntax>();
                        its2 && (!its2->dimensions.empty() || its2->signing))
                        setLoc((UHDM::BaseClass*)ts, its2->keyword.range());
                }
                // The ELABORATED pass must not move a DEF-pass-owned shared
                // typespec (an import CLONE) onto the top package view:
                // Surelog keeps one object at its def-view instance. Fresh
                // top-built formal typespecs are absent from the marker and
                // still take the elaborated instance.
                // § importCopyAggFormalOwnCopy32 — a wildcard-import CLONE's
                // AGGREGATE formal must not re-stamp the SHARED listing clone
                // it is bound to: that object is owned by the last importer
                // (§ pkgImportAggCloneLastWriter32) while the clone's own
                // formals name the HOME package.  Golden splits them into two
                // objects (t42a: `uses=7` shared vs `uses=1` per clone
                // formal); take a private copy and let the stamp below write
                // that.  Aggregates only — a scalar/vector formal already
                // holds a per-declaration LAW-S copy and never touches the
                // shared object.
                if (importCopyTsInst && ts &&
                    pkgImportCloneOwner32.count((UHDM::typespec*)ts))
                    if (auto* acp32 = [&]() -> UHDM::typespec* {
                            auto* src478 = (UHDM::typespec*)ts;
                            auto* cp478 = aggImportCloneCopy32(src478);
                            // § aliasFormalCopyPerClone478 (r11u478,
                            // R11U478_ALIASCOPY_OFF; cases
                            // tools/probe/r11u478repro/cases/AF; the face
                            // (d) of uvm_param_vif_config_db) — the bare
                            // alias-of-alias enum copy § cloneAliasFormalOwnChain214
                            // gives a clone's formal is the formal's OWN
                            // typespec (compileTfPortList compiles it per
                            // subroutine), so every importing package's
                            // clones hold their own copy whose alias ref is
                            // named by its own parent chain (golden
                            // sfr_agent_pkg:: / tb_params_pkg:: /
                            // sfr_test_pkg::uvm_sequencer_base::
                            // set_arbitration::val::UVM_SEQ_ARB_TYPE, three
                            // objects).  The memo of § importCopyAggFormalOwnCopy32
                            // handed every importer the ONE copy keyed by the
                            // shared listing clone, re-parented to the last
                            // io_decl, so all names read the last importer's.
                            // One copy per IMPORTING PACKAGE object: within
                            // one importer the formals of two subroutines
                            // share it, its span the last writer's type token
                            // (r11u231 AL/a04, golden q's pf `v` and
                            // set_arbitration's `val` both at 11:39; cases
                            // AF/af09); a copy another package's io_decl has
                            // claimed is replaced by a fresh one.
                            auto pkg478 = [](const UHDM::any* x) -> const UHDM::any* {
                                for (; x; x = x->VpiParent())
                                    if (x->UhdmType() == UHDM::uhdmpackage)
                                        return x;
                                return nullptr;
                            };
                            if (!cp478 || cp478->UhdmType() != UHDM::uhdmenum_typespec)
                                return cp478;
                            auto adt478 = arg->getDeclaredType();
                            if (!adt478 || adt478->getType().kind != SymbolKind::TypeAlias ||
                                adt478->getType().as<TypeAliasType>().targetType.getType().kind !=
                                    SymbolKind::TypeAlias ||
                                !lawOn(478, "R11U478_ALIASCOPY_OFF"))
                                return cp478;
                            const UHDM::any* ip478 = pkg478(io);
                            if (!ip478)
                                return cp478;
                            // the copy of each (shared listing clone,
                            // importing package object), a side map read
                            // only here
                            static std::map<std::pair<const UHDM::typespec*, const UHDM::any*>,
                                            UHDM::typespec*>
                                per478;
                            const auto key478 = std::make_pair((const UHDM::typespec*)src478, ip478);
                            if (auto f478 = per478.find(key478); f478 != per478.end())
                                return f478->second;
                            if (!cp478->VpiParent() ||
                                cp478->VpiParent()->UhdmType() != UHDM::uhdmio_decl ||
                                pkg478(cp478->VpiParent()) == ip478) {
                                per478[key478] = cp478;
                                return cp478;
                            }
                            aggImportCloneCopy32Map.erase(src478);
                            auto* fresh478 = aggImportCloneCopy32(src478);
                            if (!fresh478)
                                return cp478;
                            per478[key478] = fresh478;
                            lawTrace(478, "aliasFormalCopyPerClone478",
                                     std::string(arg->name) + " " +
                                         std::string(src478->VpiName()));
                            return fresh478;
                        }()) {
                        ts = acp32;
                        // § importCloneAliasEnumBareName36 — inside a clone
                        // body that private copy is BARE-named when the
                        // typedef is an ALIAS OF AN ALIAS, and only then.
                        // § importCloneBareTdAlias16's reason ("the clone's
                        // chain is re-minted against the IMPORTING package,
                        // so nothing in it is the object writeDataTypes
                        // prefixed") reaches one typespec kind further than
                        // LAW S ever did, because LAW S deliberately excludes
                        // an alias-of-alias from taking a copy at all.
                        // t48b holds the control in the same golden:
                        //   DEFPKG aa49::use_ae48 io0 'ae48_t'@home49!TOP
                        //     (alias of an alias -> BARE)
                        //   DEFPKG aa49::use_de48 io0
                        //     'home49::de48_t'@home49!TOP  (direct enum ->
                        //     QUALIFIED, and we already matched it)
                        // SeqDriver's `UVM_SEQ_ARB_TYPE` is the alias arm:
                        // `typedef uvm_sequencer_arb_mode UVM_SEQ_ARB_TYPE`.
                        if (auto adt36 = arg->getDeclaredType();
                            adt36 &&
                            adt36->getType().kind == SymbolKind::TypeAlias &&
                            adt36->getType()
                                    .as<TypeAliasType>()
                                    .targetType.getType()
                                    .kind == SymbolKind::TypeAlias) {
                            std::string qn36(acp32->VpiName());
                            if (auto p36 = qn36.rfind("::");
                                p36 != std::string::npos)
                                acp32->VpiName(qn36.substr(p36 + 2));
                            // § cloneAliasFormalOwnChain214 (r11u214, map 13's
                            // UVM_SEQ_ARB_TYPE family, the clone half: golden
                            // MiniAmiq / SeqDriver `svaunit_pkg::` /
                            // `adpcm_pkg::uvm_sequencer_base::set_arbitration::
                            // val::UVM_SEQ_ARB_TYPE`, ours the shared object's
                            // `work@<importer>.uvm_pkg::UVM_SEQ_ARB_TYPE`) —
                            // the bare copy Surelog mints for the clone's
                            // formal is the formal's OWN typespec:
                            // compileTfPortList compiles the type in the
                            // subroutine and populateCoreMembers(type, type,
                            // ts) places it at the formal's type token (golden
                            // uvm_sequencer_base.svh 1381:51-1381:67), under
                            // the io_decl, with its own typedef-alias ref,
                            // whose full name ComputeFullName reads through
                            // that parent.  Ours shared the listing object's
                            // alias ref (its importer-scoped stored name) and
                            // kept the base typedef's span.  The copy takes
                            // the io_decl as parent, a private alias ref to
                            // the same target (no stored name) and the type
                            // token's span and file.  Switch
                            // R11U214_CLONENAME_OFF.
                            if (lawOn(214, 219, "R11U214_CLONENAME_OFF") &&
                                acp32->UhdmType() == UHDM::uhdmenum_typespec) {
                                auto* ce214 = (UHDM::enum_typespec*)acp32;
                                acp32->VpiParent(io);
                                if (auto* oa214 = ce214->Typedef_alias();
                                    oa214 && oa214->VpiParent() != acp32) {
                                    auto* na214 = s.MakeRef_typespec();
                                    na214->VpiParent(acp32);
                                    na214->Actual_typespec(
                                        (UHDM::typespec*)oa214->Actual_typespec());
                                    ce214->Typedef_alias(na214);
                                }
                                if (argTsyn &&
                                    argTsyn->sourceRange().start() !=
                                        SourceLocation::NoLocation) {
                                    acp32->VpiFile(fullFilePath(
                                        argTsyn->sourceRange().start()));
                                    setLoc(acp32, argTsyn->sourceRange());
                                }
                                lawTrace(214, "CLONENAME", std::string(arg->name));
                                // § cloneAliasTargetOwnCopy231 — recorded for
                                // the design-final copy (UhdmExporter).
                                if (ce214->Typedef_alias() &&
                                    ce214->Typedef_alias()->VpiParent() == acp32)
                                    r231CloneAliasRefs().push_back(
                                        (void*)ce214->Typedef_alias());
                            }
                        }
                    }
                // § sharedTdRefNoRestamp9, SITE 3 of 4 — the FORMAL.
                const SharedTd9 shArg9 =
                    sharedTypedefTsRef9(*arg, (const UHDM::typespec*)ts);
                if (tsInst &&
                    !foreignSharedTs(*arg, (const UHDM::typespec*)ts) &&
                    shArg9 != SharedTd9::PkgClassTs &&
                    shArg9 != SharedTd9::ClassOther &&
                    !(shArg9 == SharedTd9::ClassKeyTs &&
                      clsKeyRefNoStamp751(comp, *arg, std::string(arg->name))) &&
                    !(pkgTopEmit &&
                      defPassOwnedTs.count((UHDM::typespec*)ts))) {
                    ((UHDM::typespec*)ts)->Instance(
                        importCopyTsInst ? importCopyTsInst : tsInst);
                    stampElemTsInstance(
                        (UHDM::typespec*)ts,
                        (UHDM::instance*)((UHDM::typespec*)ts)->Instance());
                    if (importCopyTsInst && importCopyTsCollect)
                        importCopyTsCollect->push_back((UHDM::typespec*)ts);
                }
                rt->Actual_typespec(ts);
            }
            // § classTypeParamTdGroupLastWins33c, the NAME half.  The group's
            // first formal built the object through its own ordinary arm — so
            // its KIND is already the resolved type's — and this renames it to
            // the winning typedef and publishes it for the rest of the group.
            if (grpKey33c && ts)
                if (auto& slot33c = tpGroupTs33c[grpKey33c]; !slot33c) {
                    ((UHDM::typespec*)ts)
                        ->VpiName(tpGroupWinner33c[grpKey33c]->name);
                    slot33c = (UHDM::typespec*)ts;
                }
            // § clsTdArgAliasTwin414 (r11u414, R11U414_ARGALIASTWIN_OFF; cases
            // tools/probe/r11u414repro/cases/TA; sv-tests
            // generic/member/class_member_test_9.sv) — a formal typed by a
            // CLASS- or MODULE-scope typedef of an integer atom, scalar bit,
            // string, real or time kind binds a twin compiled at the formal's
            // type token: same kind, named after the typedef, its
            // vpiTypedefAlias a ref_typespec to the typedef's own object, no
            // parent (compileTfPortList's per-formal compile; the vector kinds
            // already take § tfFormalTs's named clone above).  A package or
            // $unit typedef binds the shared object (TA/ta07); a typedef of a
            // type parameter or of another typedef abstains (TA/ta08).
            if (auto adt414 = arg->getDeclaredType();
                adt414 && adt414->getType().kind == SymbolKind::TypeAlias && argTsyn &&
                rt->Actual_typespec() &&
                lawOn(414, "R11U414_ARGALIASTWIN_OFF"))
                if (auto* asc414 = adt414->getType().getParentScope();
                    asc414 && (asc414->asSymbol().kind == SymbolKind::ClassType ||
                               asc414->asSymbol().kind == SymbolKind::InstanceBody) &&
                    // § tdArgTwinOwnScope414v (v11u414, R11V414_ARGTWINSCOPE_OFF;
                    // cases tools/probe/v11u414repro/cases/VA) — golden binds
                    // the typedef's own object, no twin, when the typedef is
                    // not declared in the subroutine's own class or module (an
                    // inherited typedef VA/va13 and va25, an enclosing class's
                    // typedef va20, another class's D::T VI/vi05), when the
                    // type is written scoped (C::i_t: golden an
                    // unsupported_typespec, VA/va19), for a DPI import (va14,
                    // va21, va26, va31) and for a subroutine whose DPI export
                    // item precedes its definition (va22, va30: the export's
                    // compileFunctionPrototype makes the object first).
                    (!fixOn(414, "R11V414_ARGTWINSCOPE_OFF") ||
                     (asc414 == sub.getParentScope() &&
                      argTsyn->kind == syntax::SyntaxKind::NamedType &&
                      argTsyn->as<syntax::NamedTypeSyntax>().name->kind ==
                          syntax::SyntaxKind::IdentifierName &&
                      (sub.flags & MethodFlags::DPIImport) == MethodFlags::None &&
                      !dpiExportItem216(sub))))
                    if (auto* asyn414 = adt414->getType().getSyntax();
                        asyn414 && asyn414->kind == syntax::SyntaxKind::TypedefDeclaration &&
                        // a typedef of a TYPE PARAMETER or of another typedef
                        // (uvm_imps.svh `typedef IMP this_imp_type;`, the
                        // § classTypeParamTdGroupLastWins33c group) abstains
                        adt414->getType().as<TypeAliasType>().targetType.getType().kind !=
                            SymbolKind::TypeAlias &&
                        !grpKey33c)
                        if (auto tit414 = typedefTs.find(&adt414->getType());
                            tit414 != typedefTs.end() && tit414->second &&
                            rt->Actual_typespec() == tit414->second) {
                            auto* tsd414 = tit414->second;
                            UHDM::typespec* tw414 = nullptr;
                            switch (tsd414->UhdmType()) {
                                case UHDM::uhdmint_typespec: tw414 = s.MakeInt_typespec(); ((UHDM::int_typespec*)tw414)->VpiSigned(((UHDM::int_typespec*)tsd414)->VpiSigned()); break;
                                case UHDM::uhdminteger_typespec: tw414 = s.MakeInteger_typespec(); ((UHDM::integer_typespec*)tw414)->VpiSigned(((UHDM::integer_typespec*)tsd414)->VpiSigned()); break;
                                case UHDM::uhdmbyte_typespec: tw414 = s.MakeByte_typespec(); ((UHDM::byte_typespec*)tw414)->VpiSigned(((UHDM::byte_typespec*)tsd414)->VpiSigned()); break;
                                case UHDM::uhdmshort_int_typespec: tw414 = s.MakeShort_int_typespec(); ((UHDM::short_int_typespec*)tw414)->VpiSigned(((UHDM::short_int_typespec*)tsd414)->VpiSigned()); break;
                                case UHDM::uhdmlong_int_typespec: tw414 = s.MakeLong_int_typespec(); ((UHDM::long_int_typespec*)tw414)->VpiSigned(((UHDM::long_int_typespec*)tsd414)->VpiSigned()); break;
                                case UHDM::uhdmstring_typespec: tw414 = s.MakeString_typespec(); break;
                                case UHDM::uhdmreal_typespec: tw414 = s.MakeReal_typespec(); break;
                                case UHDM::uhdmshort_real_typespec: tw414 = s.MakeShort_real_typespec(); break;
                                case UHDM::uhdmtime_typespec: tw414 = s.MakeTime_typespec(); break;
                                case UHDM::uhdmbit_typespec:
                                    if (!((UHDM::bit_typespec*)tsd414)->Ranges()) {
                                        tw414 = s.MakeBit_typespec();
                                        ((UHDM::bit_typespec*)tw414)->VpiSigned(((UHDM::bit_typespec*)tsd414)->VpiSigned());
                                    }
                                    break;
                                default: break;
                            }
                            if (tw414) {
                                tw414->VpiName(adt414->getType().name);
                                setLoc((UHDM::BaseClass*)tw414, argTsyn->sourceRange());
                                if (auto st414 = argTsyn->sourceRange().start();
                                    st414 != SourceLocation::NoLocation)
                                    tw414->VpiFile(fullFilePath(st414));
                                auto* ar414 = s.MakeRef_typespec();
                                ar414->VpiFullName(std::string(adt414->getType().name));
                                ar414->VpiParent(tw414);
                                ar414->Actual_typespec(tsd414);
                                tw414->Typedef_alias(ar414);
                                rt->Actual_typespec(tw414);
                                lawTrace(414, "clsTdArgAliasTwin414", std::string(arg->name));
                            }
                        }
            // § ifaceClsScopedArgUnsup414 (r11u414, R11U414_IFCLSARG_OFF; cases
            // tests/probe/r11u414repro/cases/IT; sv-tests
            // chapter-8/8.26.3--type_access_implements.sv) — a formal written
            // `ic::T` with `ic` an INTERFACE class binds an
            // unsupported_typespec named as written: Surelog never lists an
            // interface class (§ ifaceClassNotListed408), so the scoped name
            // does not resolve.  It spans `ic::` (to the type name's start),
            // or the whole type when a direction keyword is written (IT/it02
            // `input ic::v_t c`), compileTfPortList's two placements.
            if (auto adt414b = arg->getDeclaredType();
                adt414b && adt414b->getType().kind == SymbolKind::TypeAlias && argTsyn &&
                argTsyn->kind == syntax::SyntaxKind::NamedType &&
                argTsyn->as<syntax::NamedTypeSyntax>().name->kind ==
                    syntax::SyntaxKind::ScopedName &&
                lawOn(414, "R11U414_IFCLSARG_OFF"))
                if (auto* asc414b = adt414b->getType().getParentScope();
                    asc414b && asc414b->asSymbol().kind == SymbolKind::ClassType &&
                    asc414b->asSymbol().as<ClassType>().isInterface &&
                    // § ifaceTdReaderFirst749v -- a module home writes 414's
                    // object first; the law rebinds a deferred reader at the end.
                    (!ifaceTdResolves595(asc414b, &adt414b->getType()) ||
                     ifaceTdModFix749v(asc414b))) {
                    auto& sn414 = argTsyn->as<syntax::NamedTypeSyntax>()
                                      .name->as<syntax::ScopedNameSyntax>();
                    if (sn414.left->kind == syntax::SyntaxKind::IdentifierName &&
                        sn414.right->kind == syntax::SyntaxKind::IdentifierName) {
                        bool dir414 = false;
                        if (auto* ds414 = arg->getSyntax(); ds414 && ds414->parent &&
                            ds414->parent->kind == syntax::SyntaxKind::FunctionPort)
                            dir414 = ds414->parent->as<syntax::FunctionPortSyntax>()
                                         .direction.valid();
                        auto* u414 = s.MakeUnsupported_typespec();
                        u414->VpiName(
                            std::string(sn414.left->as<syntax::IdentifierNameSyntax>()
                                            .identifier.valueText()) +
                            "::" +
                            std::string(sn414.right->as<syntax::IdentifierNameSyntax>()
                                            .identifier.valueText()));
                        auto rr414 = argTsyn->sourceRange();
                        setLoc(u414, dir414 ? rr414
                                            : SourceRange(rr414.start(),
                                                          sn414.right->sourceRange().start()));
                        rt->Actual_typespec(u414);
                        lawTrace(414, "ifaceClsScopedArgUnsup414", std::string(arg->name));
                    }
                }
            // § ifaceScopedTdResolves595, the formal half — the formal binds
            // the typedef's own object (golden S/s03_mod io_decl a ->
            // int_typespec (T) 3:11-3:14), no use-site copy.
            if (auto adt595 = arg->getDeclaredType();
                adt595 && adt595->getType().kind == SymbolKind::TypeAlias && argTsyn &&
                argTsyn->kind == syntax::SyntaxKind::NamedType &&
                argTsyn->as<syntax::NamedTypeSyntax>().name->kind ==
                    syntax::SyntaxKind::ScopedName &&
                lawOn(414, "R11U414_IFCLSARG_OFF"))
                if (auto* asc595 = adt595->getType().getParentScope();
                    asc595 && asc595->asSymbol().kind == SymbolKind::ClassType &&
                    asc595->asSymbol().as<ClassType>().isInterface &&
                    ifaceTdResolves595(asc595, &adt595->getType()))
                    if (auto tit595 = typedefTs.find(&adt595->getType());
                        tit595 != typedefTs.end() && tit595->second) {
                        // § ifaceTdReaderFirst749v -- a reader listed after
                        // the interface class keeps 414's object.
                        if (!ifaceTdModFix749v(asc595)) {
                        rt->Actual_typespec(tit595->second);
                        lawTrace(595, "§ ifaceScopedTdResolves595", std::string(arg->name));
                        }
                    }
                    else if (ifaceTdModHome749(asc595) &&
                             (!ifaceTdModFix749v(asc595) ||
                              ifaceTdOwnQual749v(argTsyn->as<syntax::NamedTypeSyntax>()
                                                     .name->as<syntax::ScopedNameSyntax>()
                                                     .left,
                                                 asc595))) {
                        // § ifaceScopedTdModHome749 -- bound at the
                        // design's end.
                        ifaceTdDefer749().push_back({rt, (const void*)&adt595->getType()});
                        lawTrace(749, "§ ifaceScopedTdModHome749 defer", std::string(arg->name));
                    }
            // § tpPackedFormalWrap535 — a subroutine FORMAL written as a
            // module / interface TYPE PARAMETER with packed dimensions
            // (`T [N-1:0] d` under `parameter type T = logic [7:0]`) is
            // Surelog's v1.88 wrap (CompileType.cpp:2108-2183, the
            // § tpDimVecWraps510 producer): a logic_typespec whose
            // Elem_typespec is a bare ref to the type parameter's DEFAULT
            // object and whose Ranges are the written dimensions, unreduced
            // in the definition.  The formal's copy sits at the type NAME
            // only (golden cases/tpf f02 3:46-3:47; compileTfPortList
            // populates the io_decl typespec from the name node).  Ours wrote
            // a bare range-less logic_typespec over type..dims, which
            // uhdm2rtlil read as a 1-bit formal (iface_method_call_type_param_inst
            // `data`).  A class type parameter, a typedef element and a
            // generate-scope function abstain.  Grid
            // tools/probe/r11u535repro/cases/tpf.
            if (auto* cur535 = rt->Actual_typespec();
                cur535 && cur535->UhdmType() == UHDM::uhdmlogic_typespec &&
                !((UHDM::logic_typespec*)cur535)->Elem_typespec() &&
                !((UHDM::logic_typespec*)cur535)->Ranges() && argTsyn &&
                argTsyn->kind == syntax::SyntaxKind::NamedType &&
                argTsyn->as<syntax::NamedTypeSyntax>().name->kind ==
                    syntax::SyntaxKind::IdentifierSelectName)
                if (auto adt535 = arg->getDeclaredType();
                    adt535 && adt535->getType().kind == SymbolKind::PackedArrayType) {
                    const Type* lf535 = &adt535->getType();
                    while (lf535->kind == SymbolKind::PackedArrayType)
                        lf535 = &lf535->as<PackedArrayType>().elementType;
                    const TypeParameterSymbol* tp535 =
                        lf535->kind == SymbolKind::TypeAlias
                            ? typeParamOfAlias(lf535->as<TypeAliasType>())
                            : nullptr;
                    const Scope* tsc535 = tp535 ? tp535->getParentScope() : nullptr;
                    UHDM::typespec* d535 = nullptr;
                    if (tsc535 && tsc535->asSymbol().kind == SymbolKind::InstanceBody)
                        if (auto it535 = typeParamDefaultTs.find(
                                {(const void*)&tsc535->asSymbol()
                                     .as<InstanceBodySymbol>()
                                     .getDefinition(),
                                 std::string(tp535->name)});
                            it535 != typeParamDefaultTs.end())
                            d535 = it535->second;
                    // A formal of a function declared in a GENERATE block
                    // abstains (v11u535, R11V535_GENFORMAL_OFF): golden lists
                    // the definition's formal typespec as an
                    // unsupported_typespec `T` at the type name and binds the
                    // elaborated io_decl to T's default object with no
                    // written dims (tools/probe/v11u535repro/cases/tpf
                    // f18_gen_formal); the wrap read 26 dump lines further
                    // from it.  The same boundary as § tpRetBindsDefault535.
                    bool genF535 = tsc535 && sub.getParentScope() != tsc535 &&
                                   fixOn(535, "R11V535_GENFORMAL_OFF");
                    if (genF535)
                        lawTrace(535, "§ tpPackedFormalWrap535",
                                 "abstain gen " + std::string(arg->name));
                    if (d535 && !genF535 && lawOn(535, "R11U535_TPFORMALWRAP_OFF") &&
                        tpDimVecWrap510(*arg, d535, false, "R11U510_TPDIMWRAP_OFF", cur535)) {
                        auto& isn535 = argTsyn->as<syntax::NamedTypeSyntax>()
                                           .name->as<syntax::IdentifierSelectNameSyntax>();
                        setLoc(cur535, isn535.identifier.range());
                        lawTrace(535, "§ tpPackedFormalWrap535", std::string(arg->name));
                    }
                }
            // § builtinClassOutsideClassIsUnsup751 — a FORMAL of a subroutine
            // compiled outside a class body, typed by a class of the
            // built-in package: the io_decl's typespec is the placeholder.
            if (!protoOf && (oob || !classScope) && rt &&
                !(builtins && genScope && lawOn(751, "R11V751_BUILTINGEN_OFF")) &&
                lawOn(751, "R11U751_BUILTINCLSUNSUP_OFF"))
                if (auto* adt751 = static_cast<const Symbol*>(arg)->getDeclaredType()) {
                    std::string n751;
                    SourceRange r751;
                    if (builtinClsTypeName751(adt751->getTypeSyntax(), arg->getType(),
                                              n751, r751)) {
                        auto* u751 = s.MakeUnsupported_typespec();
                        u751->VpiName(n751);
                        setLoc(u751, r751);
                        if (tsInst)
                            u751->Instance(importCopyTsInst ? importCopyTsInst : tsInst);
                        rt->Actual_typespec(u751);
                        lawTrace(751, "§ builtinClassOutsideClassIsUnsup751",
                                 "formal " + std::string(arg->name));
                    }
                }
            // § scopedTypeParamIsUnsup751 — a FORMAL typed `C::T`: the
            // io_decl's typespec is the placeholder (law at the Return's kind
            // site), in every listing.
            if (rt && lawOn(751, "R11U751_SCOPEDTPUNSUP_OFF"))
                if (auto* adt751 = static_cast<const Symbol*>(arg)->getDeclaredType()) {
                    std::string n751;
                    SourceRange r751;
                    if (scopedTypeParamName751(adt751->getTypeSyntax(), arg->getType(),
                                               n751, r751)) {
                        auto* u751 = s.MakeUnsupported_typespec();
                        u751->VpiName(n751);
                        setLoc(u751, r751);
                        if (tsInst)
                            u751->Instance(importCopyTsInst ? importCopyTsInst : tsInst);
                        rt->Actual_typespec(u751);
                        lawTrace(751, "§ scopedTypeParamIsUnsup751",
                                 "formal " + std::string(arg->name));
                    }
                }
            io->Typespec(rt);
            // § omittedDefaultTs607 (r11u607, R11U607_OMITDEFAULTTS_OFF) — a
            // formal's literal DEFAULT VALUE that a call Surelog's evaluator
            // makes leaves in place is typed with the formal's typespec:
            // ExprEval::evalFunc reduces the trailing io_decls' Expr() into the
            // argument list (UHDM templates/ExprEval.cpp:8626-8646; a constant
            // reduces to itself) and its "set args" loop stamps
            // `exparg->Typespec()->Actual_typespec(tps)` on each (:8686-8690),
            // a ref_typespec with no name parented at the constant.  The call
            // is one an elaboration or continuous expression makes (the scan
            // OmitDefaultScan607: a continuous assignment d01, nested in an
            // operation d17, a generate block d18, a net declaration
            // assignment d19, a parameter initializer d12 and
            // func_default_args; an always_comb call stays bare, d09) and
            // leaves the formal to its default (d01 typed, d02 every actual
            // given: bare; d14 the last of two defaults).  Listing: a
            // package-scope subroutine's ELABORATED listing only (the
            // evaluator runs the TopPackages copy; d05 and d22: the
            // AllPackages listing bare), a module's def listing; class
            // methods, $unit subroutines and every import clone abstain.  A
            // default that is not a constant (d06 an operation, d11 a name)
            // is not typed in golden either.  Abstains: a call from inside an
            // evaluated body (d10: golden typed, residue).  The constant's
            // vpiSize (golden truncates to a logic formal's width, d03) is
            // pass 601's ground and is not written here.
            if (auto* dc607 = io->Expr(); dc607 && dc607->UhdmType() == UHDM::uhdmconstant &&
                    !((UHDM::constant*)dc607)->Typespec() && rt->Actual_typespec() &&
                    !classScope && !pkgImportCloneEmit && !importCloneEmit &&
                    !importCopyTsInst && sub.getParentScope() &&
                    lawOn(607, "R11U607_OMITDEFAULTTS_OFF")) {
                auto pk607 = sub.getParentScope()->asSymbol().kind;
                bool listing607 = pk607 == SymbolKind::Package
                                      ? pkgTopEmit
                                      : (pk607 == SymbolKind::InstanceBody ||
                                         pk607 == SymbolKind::GenerateBlock);
                if (listing607) {
                    if (!omittedDefault607()) {
                        omittedDefault607().emplace();
                        OmitDefaultScan607 sc607(*omittedDefault607());
                        comp.getRoot().visit(sc607);
                    }
                    if (omittedDefault607()->count(arg)) {
                        auto* crt607 = s.MakeRef_typespec();
                        crt607->VpiParent(dc607);
                        crt607->Actual_typespec(rt->Actual_typespec());
                        ((UHDM::constant*)dc607)->Typespec(crt607);
                        lawTrace(607, "§ omittedDefaultTs607",
                                 std::string(sub.name) + "." + std::string(arg->name));
                    }
                }
            }
            // § inlineAggFormalTypeSpan299 (r11u299, probe
            // v11u93b107repro/brk/p18_func_arg) — a formal written with an
            // INLINE struct or union type is located where compileTfPortList
            // places it: `populateCoreMembers(type, type, ts)` on the node it
            // reads as the type (CompileStmt.cpp), which is the whole data
            // type (`struct packed {..} [1:0]`, dimensions included) when a
            // direction keyword precedes it and the first token, the `struct`
            // / `union` keyword, when none does (the § tfArgQualOutsideWriter176
            // reading of the same node).  Ours spanned `struct packed` either
            // way (the declared-signal span).  Golden grid
            // tests/probe/r11u299repro/cases/PF: p01 a function, p02 a task,
            // p03 a union, p09 a class method, p11 two dimensions, p14 no
            // dimension, p15 a multi-line type, p16 an interface function,
            // p17 a $unit function (the dimensions' typespec the typespec the
            // formal binds), p13 no direction (the keyword).  Switch
            // R11U299_INLAGGFORMAL_OFF.
            if (argTsyn && rt->Actual_typespec() &&
                (argTsyn->kind == syntax::SyntaxKind::StructType ||
                 argTsyn->kind == syntax::SyntaxKind::UnionType) &&
                lawOn(299, "R11U299_INLAGGFORMAL_OFF")) {
                auto* t299 = rt->Actual_typespec();
                auto k299 = t299->UhdmType();
                const syntax::FunctionPortSyntax* fp299 = nullptr;
                for (auto q = arg->getSyntax(); q; q = q->parent) {
                    if (q->kind == syntax::SyntaxKind::FunctionPort) {
                        fp299 = &q->as<syntax::FunctionPortSyntax>();
                        break;
                    }
                    if (q->kind == syntax::SyntaxKind::FunctionDeclaration ||
                        q->kind == syntax::SyntaxKind::TaskDeclaration)
                        break;
                }
                if (fp299 && fp299->dataType == argTsyn &&
                    (k299 == UHDM::uhdmstruct_typespec ||
                     k299 == UHDM::uhdmunion_typespec ||
                     k299 == UHDM::uhdmpacked_array_typespec)) {
                    auto& su299 = argTsyn->as<syntax::StructUnionTypeSyntax>();
                    SourceRange r299 = fp299->direction.valid()
                                           ? argTsyn->sourceRange()
                                           : su299.keyword.range();
                    if (r299.start() != SourceLocation::NoLocation) {
                        auto o299 = std::make_tuple(t299->VpiLineNo(), t299->VpiColumnNo(),
                                                    t299->VpiEndLineNo(),
                                                    t299->VpiEndColumnNo());
                        setLoc(t299, r299);
                        if (o299 != std::make_tuple(t299->VpiLineNo(), t299->VpiColumnNo(),
                                                    t299->VpiEndLineNo(),
                                                    t299->VpiEndColumnNo()))
                            lawTrace(299, "inlineAggFormalTypeSpan299",
                                  std::string(arg->name) +
                                      (fp299->direction.valid() ? " dir" : " nodir"));
                    }
                }
            }
            // § oobClassTdFirstClassKey231 — recorded for the design-final
            // re-point (UhdmExporter; law and decode there): the written
            // bare name of an out-of-body definition's formal type.
            if (oob && argTsyn && argTsyn->kind == syntax::SyntaxKind::NamedType &&
                argTsyn->as<syntax::NamedTypeSyntax>().name->kind ==
                    syntax::SyntaxKind::IdentifierName)
                r231OobClassTdRefs().push_back(
                    {(void*)rt, std::string(argTsyn->as<syntax::NamedTypeSyntax>()
                                                .name->as<syntax::IdentifierNameSyntax>()
                                                .identifier.valueText())});
            deferForeignTopTs(*arg, rt, (const UHDM::typespec*)ts);
            emitIoRanges34(*arg, io, fullName + sep + std::string(arg->name),
                           tsInst, !protoOf);
            ios->push_back(io);
            // A class-method formal IS reachable from the body, but only an
            // if/case CONDITION ref actually binds it (classMethodNoBind).
            funcMap[arg] = io;
            dvFormals13[arg] = io; // § formalDefaultBindsLikeBody13
            si.argTs.push_back({ts, bareImplicit ? (const void*)argTsyn : nullptr});
        }
        // § qualifiedLifetimeMethodLosesNamePortsBody46 attaches no formals for
        // the same reason § 27 attaches none: the `Tf_port_list` derives from a
        // node that came out invalid.  The io_decls are still BUILT (the body
        // binder's maps are populated from them) and then left unattached,
        // exactly as § 27 leaves a qualified constructor's.
        if (!ios->empty() && !qualCtor27 && !qualLifetime46)
            tf->Io_decls(ios);

        // The prototype listing ends here: no body, no locals, no params, and
        // no subMap registration (calls bind the DEFINITION object, which the
        // second group emits from the same SubroutineSymbol).
        if (protoOf) {
            // § externProtoInBodyCallBinds12 — SITE 2 of 2, the `extern`
            // prototype.  The comment two lines up ("calls bind the DEFINITION
            // object") is the defect: golden binds THIS object, the one the
            // class_defn lists, for every call written inside the class body.
            // The key is the DEFINITION's SubroutineSymbol, because that is
            // what slang resolves the call to (`createOutOfBlock`), and it is
            // also the key `subMap` will later hold the definition object
            // under -- so the call sites read this map FIRST and the redirect
            // needs no second lookup.  Arm v1 `call_ef` / `call_es` /
            // `call_etv` / `prop_es` / `prop_esb`, arm v2 `call_mef`.
            if (tf->UhdmType() == UHDM::uhdmfunction)
                classProtoFn12[&sub] = (UHDM::function*)tf;
            tfs->push_back(tf);
            continue;
        }

        emitParameters(sub, tf, fullName, funcMap, /*topView=*/false, nullptr,
                       /*inPackage=*/false, /*topShareTs=*/false, /*funcScope=*/true);
        // A TASK-scope parameter is a body STATEMENT, not a task property:
        // Surelog drops the vpiParameter listing entirely and keeps the
        // parameter only as its param_assign's Lhs -- whole-declarator span
        // (the assign's own), vpiLocalParam, no typespec and no value -- with
        // the value expression left unparented and untyped. The param_assign
        // itself moves into the body begin (StmtEmit's statement-list arm
        // prepends it and re-parents it there). A FUNCTION keeps the ordinary
        // function-level model: probe r10c4_p1's `function int F; parameter
        // flen = 11; ...` dumps vpiParameter + a function-parented
        // param_assign byte-identically today.
        std::vector<UHDM::param_assign*> taskBodyPa9;
        std::vector<SourceRange> taskBodyPaAnchor9;
        const bool fnBodyPa536 = ansiFnBodyParams536(sub);
        // ...and a TASK declares its body parameter the same way, with or
        // without a port-list paren: compileTask's statement walk reaches the
        // same compileStmt case (CompileStmt.cpp:611-660), so the Lhs keeps
        // its declared typespec and no signedness (golden FL f07, f17, f18;
        // the rest of the task model is unchanged).
        const bool taskParenPa536 = sub.subroutineKind == SubroutineKind::Task &&
                                    lawOn(536, "R11U536_TASKPARAMTS_OFF");
        const bool typedPa536 = fnBodyPa536 || taskParenPa536;
        if ((sub.subroutineKind == SubroutineKind::Task || fnBodyPa536) &&
            tf->Param_assigns()) {
            if (fnBodyPa536)
                lawTrace(536, "ansiFnBodyParamIsStatement536", fullName);
            for (auto* pa9 : *tf->Param_assigns()) {
                taskBodyPa9.push_back(pa9);
                if (auto* lhs9 = pa9->Lhs();
                    lhs9 && lhs9->UhdmType() == UHDM::uhdmparameter) {
                    auto* pv9 = (UHDM::parameter*)lhs9;
                    pv9->VpiLineNo(pa9->VpiLineNo());
                    pv9->VpiColumnNo(pa9->VpiColumnNo());
                    pv9->VpiEndLineNo(pa9->VpiEndLineNo());
                    pv9->VpiEndColumnNo(pa9->VpiEndColumnNo());
                    pv9->VpiLocalParam(true);
                    // A function's keeps its declared typespec and loses its
                    // signedness (§ ansiFnBodyParamIsStatement536).
                    // An untyped declaration (`localparam A = 3`) has none:
                    // compileTypespec of an empty data_type_or_implicit
                    // returns null (CompileStmt.cpp:613-616, golden FL f05).
                    bool implicit536 = false;
                    if (typedPa536)
                        for (auto& pm536 : sub.members())
                            if (pm536.kind == SymbolKind::Parameter &&
                                pm536.name == pv9->VpiName()) {
                                auto* ps536 = pm536.getSyntax();
                                while (ps536 &&
                                       ps536->kind != syntax::SyntaxKind::ParameterDeclaration)
                                    ps536 = ps536->parent;
                                if (ps536) {
                                    auto& pd536 =
                                        ps536->as<syntax::ParameterDeclarationSyntax>();
                                    if (pd536.type &&
                                        pd536.type->kind == syntax::SyntaxKind::ImplicitType) {
                                        auto& it536 =
                                            pd536.type->as<syntax::ImplicitTypeSyntax>();
                                        implicit536 = !it536.signing &&
                                                      it536.dimensions.empty();
                                    }
                                }
                                break;
                            }
                    if (fnBodyPa536) {
                        pv9->VpiSigned(false);
                        // Named like every other member of the subroutine
                        // (`p::f::A` in a package, golden FL f09).
                        std::string fn536 = fullName + sep + std::string(pv9->VpiName());
                        pv9->VpiFullName(fn536);
                        if (auto* rt536 = pv9->Typespec()) {
                            rt536->VpiFullName(fn536);
                            // In a package its typespec is the package's
                            // (vpiInstance, golden FL f09).
                            if (m->UhdmType() == UHDM::uhdmpackage)
                                if (auto* at536 = (UHDM::typespec*)rt536->Actual_typespec();
                                    at536 && !at536->Instance())
                                    at536->Instance((UHDM::instance*)m);
                        }
                    }
                    if (taskParenPa536)
                        pv9->VpiSigned(false);
                    if (!typedPa536 || implicit536)
                        pv9->Typespec(nullptr);
                    // v11u536 (R11V536_TSNOPARENT_OFF): every kept typespec
                    // of a body parameter has no parent, not only a ranged
                    // one (golden FL f01/f07/f09/f12/f20 and v11u536 VF v02
                    // `int A` in an interface, v21 a two-dimension logic,
                    // v35/v37 `int K` beside a ranged localparam: no
                    // vpiParent; ours had the parameter on the last four).
                    if (typedPa536 && !implicit536 &&
                        fixOn(536, "R11V536_TSNOPARENT_OFF"))
                        if (auto* rt536 = pv9->Typespec())
                            if (auto* at536 = (UHDM::typespec*)rt536->Actual_typespec();
                                at536 && at536->VpiParent() == pv9)
                                at536->VpiParent(nullptr);
                    // The declared typespec is compiled with Reduce::Yes and
                    // no parent (CompileStmt.cpp:613-616): a computed packed
                    // bound folds to a 64-bit constant at its first operand's
                    // span, INT when a signed operand (an `int` parameter, an
                    // INT literal) reaches it, else UINT (reduceExpr's
                    // encoder), and the typespec has no vpiParent (golden
                    // rggen_bit_field_counter.sv:105 `bit [WIDTH-1:0]`
                    // -> INT:7 at `WIDTH`; FL f21).
                    if (typedPa536 && !implicit536 &&
                        lawOn(536, "R11U536_STMTPARAMRANGE_OFF"))
                        if (auto* rt536 = pv9->Typespec())
                            if (auto* at536 = (UHDM::typespec*)rt536->Actual_typespec()) {
                                const Symbol* ps536 = nullptr;
                                for (auto& pm536 : sub.members())
                                    if (pm536.kind == SymbolKind::Parameter &&
                                        pm536.name == pv9->VpiName())
                                        ps536 = &pm536;
                                UHDM::VectorOfrange* rg536 = nullptr;
                                if (at536->UhdmType() == UHDM::uhdmlogic_typespec)
                                    rg536 = ((UHDM::logic_typespec*)at536)->Ranges();
                                else if (at536->UhdmType() == UHDM::uhdmbit_typespec)
                                    rg536 = ((UHDM::bit_typespec*)at536)->Ranges();
                                const Type* ty536 =
                                    ps536 ? &ps536->as<ParameterSymbol>().getType().getCanonicalType()
                                          : nullptr;
                                if (rg536 && rg536->size() == 1 && ty536 &&
                                    ty536->kind == SymbolKind::PackedArrayType) {
                                    auto fr536 = ty536->as<PackedArrayType>().range;
                                    auto* r536 = (*rg536)[0];
                                    bool any536 = false;
                                    auto fold536 = [&](const UHDM::expr* e, int32_t v)
                                        -> UHDM::expr* {
                                        if (!e || e->UhdmType() == UHDM::uhdmconstant)
                                            return nullptr;
                                        bool sgn = false;
                                        const UHDM::any* first = e;
                                        std::function<void(const UHDM::any*)> scan =
                                            [&](const UHDM::any* n) {
                                                if (!n)
                                                    return;
                                                if (n->UhdmType() == UHDM::uhdmoperation) {
                                                    if (auto* os = ((const UHDM::operation*)n)->Operands())
                                                        for (auto* o : *os)
                                                            scan(o);
                                                } else if (n->UhdmType() == UHDM::uhdmconstant) {
                                                    auto ct = ((const UHDM::constant*)n)->VpiConstType();
                                                    if (ct == vpiIntConst || ct == vpiDecConst)
                                                        sgn = true;
                                                } else if (n->UhdmType() == UHDM::uhdmref_obj) {
                                                    auto* sy = Lookup::unqualified(
                                                        sub, ((const UHDM::ref_obj*)n)->VpiName());
                                                    if (sy && sy->kind == SymbolKind::Parameter &&
                                                        sy->as<ParameterSymbol>().getType().isSigned())
                                                        sgn = true;
                                                }
                                            };
                                        scan(e);
                                        // v11u536 (R11V536_RANGEINT_OFF): an
                                        // operation folds to INT whatever its
                                        // operands' signedness (v11u536 VF
                                        // v38 r1 `N-1`, r3, r5, r6 `N+N`, r7
                                        // `N-8'd1` with N logic [7:0] or int
                                        // unsigned: golden INT every time).
                                        if (e->UhdmType() == UHDM::uhdmoperation &&
                                            fixOn(536, "R11V536_RANGEINT_OFF"))
                                            sgn = true;
                                        if (e->UhdmType() == UHDM::uhdmoperation)
                                            if (auto* os = ((const UHDM::operation*)e)->Operands();
                                                os && !os->empty())
                                                first = (*os)[0];
                                        auto* c = s.MakeConstant();
                                        c->VpiValue((sgn ? "INT:" : "UINT:") + std::to_string(v));
                                        c->VpiDecompile(std::to_string(v));
                                        c->VpiSize(64);
                                        c->VpiConstType(sgn ? vpiIntConst : vpiUIntConst);
                                        c->VpiParent(r536);
                                        c->VpiFile(std::string(first->VpiFile()));
                                        c->VpiLineNo(first->VpiLineNo());
                                        c->VpiColumnNo(first->VpiColumnNo());
                                        c->VpiEndLineNo(first->VpiEndLineNo());
                                        c->VpiEndColumnNo(first->VpiEndColumnNo());
                                        any536 = true;
                                        return c;
                                    };
                                    if (auto* l536 = fold536(r536->Left_expr(), fr536.left))
                                        r536->Left_expr(l536);
                                    if (auto* q536 = fold536(r536->Right_expr(), fr536.right))
                                        r536->Right_expr(q536);
                                    if (any536)
                                        lawTrace(536, "ansiFnBodyParamIsStatement536",
                                                 "range " + std::string(pv9->VpiName()));
                                    at536->VpiParent(nullptr);
                                }
                            }
                    pv9->VpiValue(std::string());
                }
                if (auto* rhs9 = pa9->Rhs();
                    rhs9 && rhs9->UhdmType() == UHDM::uhdmconstant) {
                    ((UHDM::constant*)rhs9)->Typespec(nullptr);
                    rhs9->VpiParent(nullptr);
                }
            }
            tf->Parameters(nullptr);
            // ...and it is not in the body's scope either: a body reference to
            // the name resolves to NOTHING and mints an implicit wire in the
            // enclosing module, exactly like any other unresolved bare name
            // (probe r10c4_p1 C/D: `$display(clen)` binds work@m.clen, a
            // module-level logic_net, not the parameter).
            for (auto& pm9 : sub.members())
                if (pm9.kind == SymbolKind::Parameter)
                    funcMap.erase(&pm9);
            // The declaration's WHOLE statement span (`parameter x = 1;`,
            // keyword through semicolon) is what the wrapper anchors at when
            // a parameter happens to be the body's second item.
            for (auto& pm9 : sub.members()) {
                if (pm9.kind != SymbolKind::Parameter)
                    continue;
                auto* psyn9 = pm9.getSyntax();
                while (psyn9 && psyn9->parent &&
                       psyn9->kind !=
                           syntax::SyntaxKind::ParameterDeclarationStatement)
                    psyn9 = psyn9->parent;
                // One declaration with several declarators is ONE body item
                // (golden FL f04: the begin at the item after it).
                if (psyn9 && fnBodyPa536 &&
                    std::find(taskBodyPaAnchor9.begin(), taskBodyPaAnchor9.end(),
                              psyn9->sourceRange()) != taskBodyPaAnchor9.end())
                    continue;
                if (psyn9)
                    taskBodyPaAnchor9.push_back(psyn9->sourceRange());
            }
            taskBodyPaAnchor9.resize(taskBodyPa9.size(),
                                     SourceRange::NoLocation);
        }
        if (m->UhdmType() == UHDM::uhdmmodule_inst) {
            implicitNetModule = (UHDM::module_inst*)m;
            implicitNetPrefix = prefix;
        }

        // Function-local variables attach to the function's Variables.
        std::vector<UHDM::variables*> fnBlockLocalPav;
        // § anonEnumPackedDimTs653 — each local's wrapper, parented at the
        // local's final scope once the body is built (below)
        std::vector<std::pair<UHDM::typespec*, UHDM::variables*>> anonEnumLocals653;
        // Which LRM production the body parsed under decides the whole local
        // model — `{ tf_item_declaration }` (the paren-less header) versus
        // `{ block_item_declaration }` (the parenthesized one):
        //   * TF-ITEM shape: locals stay FUNCTION-parented at the declared-
        //     type span, carry vpiAutomatic, and get NO wrapper begin
        //     (func_block, const_fold_func, PackFunc, FuncNoArgs,
        //     LocalVarTypespec, TaskDecls).
        //   * BLOCK-ITEM shape: name-span, NON-automatic locals owned by a
        //     synthesized body `begin` and dual-listed under the subroutine
        //     (func_upto, func_local_array, PackFuncParent, VarInFor,
        //     FuncParam).
        // Probe-verified against Surelog across module / package / class
        // scope, static and automatic, task and function: a FUNCTION takes
        // the block shape exactly when its header carries a port-list paren
        // (`function int f();` blockifies, `function int f;` does not), while
        // a TASK takes it whenever the body declares no io — a paren-less
        // `task t; int x; ...` blockifies, and only a body-style
        // `input`/`output`/`inout` declaration pushes it back to tf-items.
        // This supersedes the implicit-vs-explicit-body and
        // static-with-unpacked-local proxies: a body that IS one explicit
        // `begin` blockifies its locals just the same, and the wrapper the
        // static-unpacked arm used to synthesize is the plain body wrapper
        // StmtEmit's statement-list arm now builds.
        bool bodyIoDecl9 = false;
        bool portParens9 = false;
        if (auto fsyn9 = sub.getSyntax())
            if (auto* fd9 = fsyn9->as_if<syntax::FunctionDeclarationSyntax>()) {
                portParens9 = fd9->prototype->portList != nullptr;
                for (auto* it9 : fd9->items)
                    if (it9->kind == syntax::SyntaxKind::PortDeclaration)
                        bodyIoDecl9 = true;
            }
        bool blockItems9 =
            !bodyIoDecl9 &&
            (portParens9 || sub.subroutineKind == SubroutineKind::Task);
        // § tfItemLocalDeclaredAsData502 (r11u502, Surelog v1.88 bef81f3efe
        // "a non-ANSI function's local arrays keep their unpacked dimension",
        // #4204) — the TF-ITEM production (`blockItems9` false: a function
        // written without a port list, or any subroutine whose body declares a
        // port) now compiles each body local through compileDataDeclaration,
        // the ANSI body path (third_party/Surelog/src/DesignCompile/
        // CompileStmt.cpp:1781-1799), and lists THAT variable on the
        // subroutine (:1809-1811, :1825-1829).  So an array local is the
        // block-item array_var (vpiArrayType static 1 / dynamic 2 / assoc 3 /
        // queue 4, CompileStmt.cpp:1238-1262, an array typedef included), not
        // the v1.87 element variable, and every local is located at its NAME
        // (populateCoreMembers(Var, Var, ...), :1210 / :1216), not its data
        // type.  The flags: the listed object takes `!is_static` (:1826, the
        // written `static` only), the ELEMENT of an array_var takes
        // compileDataDeclaration's own automatic_status, which with pstmt =
        // nullptr is the written `automatic` only (:1140-1157).  Grid
        // tools/probe/r11u502repro/cases/TA.  Switch R11U502_TFDECL_OFF
        // (arrays and flags), R11U502_TFNAMESPAN_OFF (the scalar name span).
        const bool tfDecl502 =
            !blockItems9 && lawOn(502, "R11U502_TFDECL_OFF");
        const bool declArr502 = blockItems9 || tfDecl502;
        const bool tfNameSpan502 =
            !blockItems9 && lawOn(502, "R11U502_TFNAMESPAN_OFF");
        // § ctorBodyLocalsNotOnFunc71 — the body locals this block collects.
        // Hoisted out of the block ONLY so the `$bits(<formal>)` io_decl
        // binding below keeps running over exactly the set it ran over before
        // this pass: that loop used to read `tf->Variables()`, and a
        // constructor no longer HAS one.  Reading the collected vector instead
        // of the emitted vector keeps the binder's input identical for
        // constructor and non-constructor alike, so the gate below changes
        // what is EMITTED and nothing else.
        UHDM::VectorOfvariables* fvarsAll71 = nullptr;
        {
            auto* fvars = s.MakeVariablesVec();
            for (auto& fmv : sub.members()) {
                // The implicit `this` handle is not a local.
                if (fmv.name == "this")
                    continue;
                if (fmv.kind != SymbolKind::Variable || &fmv == sub.returnValVar)
                    continue;
                bool isArg = false;
                for (auto arg : sub.getArguments())
                    // A body re-declaration of a formal (input [4:0] r;
                    // reg [4:0] r;) merges into the formal — no separate
                    // local var (match by NAME, not symbol).
                    if (arg == &fmv || arg->name == fmv.name)
                        isArg = true;
                if (isArg)
                    continue;
                // A QUEUE / DYNAMIC-array local (`C paths[$]`, `int d[]`) is
                // the same array_var shape as the fixed-size one below, with
                // vpiArrayType vpiQueueArray/vpiDynamicArray and an UNBOUNDED
                // array_typespec range: [0 : $] (vpiUnboundedConst, size 1)
                // for a queue, [0 : "unsized"] (vpiStringConst, size 0) for a
                // dynamic array.  The element typespec is the declaration's
                // own (makeTypespec looks through the array dims) and is
                // SHARED by the reg and the array_typespec's Elem_typespec.
                // Surelog, probe-verified for class-handle and int elements
                // (ClassVar / LocalScopeHierPath / ArrayMethodIterator).
                // ...but ONLY under the BLOCK-ITEM production. A TF-ITEM body
                // (paren-less function header) models every array local as a
                // plain ELEMENT variable at the declared-type span instead —
                // no array_var, no element reg, no unpacked range — for
                // queues, dynamic arrays and fixed-size arrays alike (probes
                // r10c4_p9/p10: `function int f; int lq[$];` dumps an
                // automatic int_var, its `function int f();` twin an
                // array_var).
                // § nameBasedArrayTdDeclIsRefVar166, SITE 2 of 2 — the
                // SUBROUTINE-BODY (TF-ITEM) local, which is the listing the
                // `uvm_utils::find` cell also reaches.  Same law, same
                // question, asked before all three array factories; gated on
                // `blockItems9` exactly like them, so a PAREN-LESS function
                // header keeps the flat model it has today.
                if (auto* rv166 =
                        !declArr502
                            ? nullptr
                            : makeNameBasedArrayTdRefVar166(
                                  fmv, fullName + sep + std::string(fmv.name),
                                  tf,
                                  importCopyTsInst ? importCopyTsInst
                                                   : tsInst)) {
                    funcMap[&fmv] = rv166;
                    fvars->push_back(rv166);
                    continue;
                }
                // § oobLocalClassArrTdIsRefVar747, the SUBROUTINE-BODY
                // local (the block-item one and the law are at
                // src/StmtEmit.cpp): same shape, from the same question.
                // § scopedClassArrTdLocalIsClassVar747 at the same site:
                // `Owner::td` gives a class_var (law at src/StmtEmit.cpp).
                // § scopedLocalInBodyOrder747v (law at src/StmtEmit.cpp).
                const bool scoped747 =
                    declArr502 && scopedClassArrTd747(fmv, oob) &&
                    classScopedTdUnsupName11(fmv).empty() &&
                    lawOn(747, "R11U747_SCOPEDLOCALCLSVAR_OFF") &&
                    (oob || !fixOn(747, "R11V747_SCOPEDORDER_OFF") ||
                     classTdLocalVarKind10(fmv) == TdLocalVarKind10::ClassVar);
                if (scoped747 ||
                    (declArr502 && oob && oobLocalClassArrTd747(fmv) &&
                     lawOn(747, "R11U747_OOBLOCALREFVAR_OFF"))) {
                    bool savedTf747 = tfContext;
                    tfContext = true;
                    UHDM::typespec* ts747 = makeTypespec(fmv);
                    tfContext = savedTf747;
                    if (ts747) {
                        std::string lf747 = fullName + sep + std::string(fmv.name);
                        UHDM::variables* rv747 =
                            scoped747 ? (UHDM::variables*)s.MakeClass_var()
                                      : (UHDM::variables*)s.MakeRef_var();
                        rv747->VpiName(fmv.name);
                        rv747->VpiFullName(lf747);
                        rv747->VpiParent(tf);
                        setLoc(rv747, nameSpan(fmv.location, fmv.name));
                        auto* rt747 = s.MakeRef_typespec();
                        rt747->VpiFullName(lf747);
                        rt747->VpiParent(rv747);
                        rt747->Actual_typespec(ts747);
                        rv747->Typespec(rt747);
                        funcMap[&fmv] = rv747;
                        fvars->push_back(rv747);
                        lawTrace(747, scoped747
                                          ? "§ scopedClassArrTdLocalIsClassVar747"
                                          : "§ oobLocalClassArrTdIsRefVar747",
                                 lf747);
                        continue;
                    }
                }
                if (auto* av = !declArr502
                                   ? nullptr
                                   : makeQueueDynArrayVar(
                                         fmv,
                                         fullName + sep + std::string(fmv.name),
                                         tf,
                                         importCopyTsInst ? importCopyTsInst
                                                          : tsInst)) {
                    funcMap[&fmv] = av;
                    fvars->push_back(av);
                    continue;
                }
                // § assocLocalArrayVar40 — the ASSOCIATIVE half of the same
                // rule, under the same BLOCK-ITEM gate.  `promoteNamed` names
                // the ELABORATED listing, and it is spelled per LISTING rather
                // than per view flag because the three listings that carry a
                // package task_func are built at three different times:
                //   * an OUT-OF-BODY definition's own listing (`oob`) is
                //     emitted once, from emitPackageClasses, in the top view —
                //     promoted; its DEF-view twin comes from
                //     emitPackageClassMethodClones, which is exactly
                //     `cloneMode` — not promoted;
                //   * a package FREE function is emitted once per view with
                //     `pkgTopEmit` set accordingly;
                //   * an IN-BODY class method is never promoted at all
                //     (t57a `inb57::iAssocCls57::iacls` keeps the SIZE model).
                // § assocIdxNamePromoteInImportClone189 adds the FOURTH
                // listing — a WILDCARD-IMPORT CLONE, in BOTH views — to the
                // promoted set; see include/UhdmExporter.h,
                // `grep -n assocIdxNamePromoteInImportClone189`.
                if (auto* aav = !declArr502
                                    ? nullptr
                                    : makeAssocArrayVar(
                                          fmv,
                                          fullName + sep + std::string(fmv.name),
                                          tf,
                                          importCopyTsInst ? importCopyTsInst
                                                           : tsInst,
                                          promoteAssocIdxName189(oob, cloneMode,
                                                                 classScope))) {
                    funcMap[&fmv] = aav;
                    fvars->push_back(aav);
                    continue;
                }
                // An UNPACKED-array local (int a [2]) is an array_var whose
                // vpiReg is the element var (int_var); the array_typespec
                // (not the array_var) carries the unpacked-dim range, and its
                // Elem_typespec is SHARED with the reg. Not a flat var.
                if (declArr502 &&
                    fmv.getDeclaredType()->getType().getCanonicalType().kind ==
                    SymbolKind::FixedSizeUnpackedArrayType) {
                    std::string afull = fullName + sep + std::string(fmv.name);
                    // § tdArrLocalBareVar529 (r11u529, R11U529_TDARRBARE_OFF;
                    // cases tools/probe/r11u529repro/cases/TA) — a local typed
                    // by the NAME of an unpacked-array typedef with no
                    // declarator dimension (`perm_t p;`, `typedef int
                    // unsigned perm_t [W];`).  Surelog builds the array_var
                    // wrapper (vpiArrayType, ranges, element) only when the
                    // declarator carries unpacked dimensions
                    // (CompileStmt.cpp:1203, `if (unpackedDimensions)`);
                    // otherwise the local is compileVariable's result, the
                    // typedef arm of getSimpleVarFromTypespec
                    // (CompileType.cpp:226-235): a BARE array_var whose
                    // ref_typespec binds the typedef's own array_typespec
                    // (:244-250), no vpiArrayType, no vpiRange, no element
                    // variable.  Ours wrapped it like a declarator array over
                    // an anonymous array_typespec with an element var listed
                    // twice (uhdm2rtlil func_local_typedef_unpacked_array,
                    // net_whole_assign_genscope_inst: DIVERGENT).  The same
                    // shape module scope already writes (HoistKind77::
                    // ArrayTdEmpty, ElaborationStep.cpp:2022).  An importer's
                    // copy and a class method abstain (not measured).
                    if (fmv.getDeclaredType()->getType().kind == SymbolKind::TypeAlias &&
                        !pkgImportCloneEmit && !importCopyTsInst &&
                        body.asSymbol().kind != SymbolKind::ClassType &&
                        lawOn(529, "R11U529_TDARRBARE_OFF")) {
                        auto* dsyn529 = fmv.getSyntax();
                        const bool noDims529 =
                            !dsyn529 || dsyn529->kind != syntax::SyntaxKind::Declarator ||
                            dsyn529->as<syntax::DeclaratorSyntax>().dimensions.empty();
                        UHDM::typespec* ts529 = nullptr;
                        if (noDims529) {
                            bool sv529 = tfContext;
                            tfContext = true;
                            ts529 = makeTypespec(fmv);
                            tfContext = sv529;
                        }
                        if (ts529 && ts529->UhdmType() == UHDM::uhdmarray_typespec) {
                            // The reference binds Surelog's per-reference COPY
                            // of the typedef (copyArrayTypedefTs, the rule
                            // `unpackedArrayTypedefCopies` already gives a
                            // module signal): bare name, the alias reference
                            // back to the listing object, ranges and element
                            // copied, vpiInstance kept for a package home only
                            // (golden TA t01, t05).  A SCOPED written name
                            // (`pk::nib_t n;`, t07) binds the listing object.
                            // A NAMED-typedef element (`typedef b_t pair_t [2];`)
                            // resolves to the shared listing object, and
                            // compileVariable's typedef arm then hands back a
                            // ref_var (golden TA t12; the element rule of
                            // unpackedArrayTypedefCopies, EmitHelpers.h).
                            // § tdArrLocalBareVar529, verifier fix (v11u529,
                            // R11V529_TDALIAS_OFF; cases tools/probe/v11u529repro/cases/TB/tb09, tb16):
                            // a typedef OF a typedef (`typedef a_t b_t;`) resolves to the shared
                            // listing object too, and the local is the same ref_var (golden
                            // `ref_var x` bound to array_typespec b_t).
                            const bool aliasOfAlias529 =
                                fmv.getDeclaredType()->getType().as<TypeAliasType>().targetType.getType().kind ==
                                    SymbolKind::TypeAlias &&
                                fixOn(529, "R11V529_TDALIAS_OFF");
                            if (aliasOfAlias529 || !unpackedArrayTypedefCopies(
                                    fmv.getDeclaredType()->getType().as<TypeAliasType>())) {
                                auto* rv529 = s.MakeRef_var();
                                rv529->VpiName(fmv.name);
                                rv529->VpiFullName(afull);
                                rv529->VpiParent(tf);
                                setLoc(rv529, nameSpan(fmv.location, fmv.name));
                                auto* rr529 = s.MakeRef_typespec();
                                rr529->VpiFullName(afull);
                                rr529->VpiParent(rv529);
                                rr529->Actual_typespec(ts529);
                                rv529->Typespec(rr529);
                                lawTrace(529, "tdArrLocalBareVar529 ref_var", afull);
                                funcMap[&fmv] = rv529;
                                fvars->push_back(rv529);
                                continue;
                            }
                            if (auto* cp529 = tdArrUseCopy529(fmv, ts529))
                                ts529 = cp529;
                            auto* av529 = s.MakeArray_var();
                            av529->VpiName(fmv.name);
                            av529->VpiFullName(afull);
                            av529->VpiParent(tf);
                            setLoc(av529, nameSpan(fmv.location, fmv.name));
                            auto* rt529 = s.MakeRef_typespec();
                            rt529->VpiFullName(afull);
                            rt529->VpiParent(av529);
                            rt529->Actual_typespec(ts529);
                            av529->Typespec(rt529);
                            tdArrBareLocals529().insert(av529);
                            lawTrace(529, "tdArrLocalBareVar529", afull);
                            funcMap[&fmv] = av529;
                            arrayVarArrayTs[&fmv] = ts529;
                            tfLocalArrayTs9[&fmv] = ts529;
                            fvars->push_back(av529);
                            continue;
                        }
                    }
                    const Type* leaf = &fmv.getDeclaredType()->getType().getCanonicalType();
                    while (leaf->getCanonicalType().kind ==
                           SymbolKind::FixedSizeUnpackedArrayType)
                        leaf = &leaf->getCanonicalType()
                                    .as<FixedSizeUnpackedArrayType>()
                                    .elementType;
                    // The element typespec (int_typespec for int/...), shared
                    // by the reg AND the array_typespec's Elem_typespec.
                    UHDM::typespec* elemTs = nullptr;
                    UHDM::class_typespec* cls452 = nullptr;
                    auto clsArrElemTs452 = [&](const Symbol& v452,
                                               const Type& lf452)
                        -> UHDM::class_typespec* {
                        if (lf452.kind != SymbolKind::ClassType)
                            return nullptr;
                        auto* ts452 = v452.getDeclaredType()->getTypeSyntax();
                        if (!ts452 || ts452->kind != syntax::SyntaxKind::NamedType)
                            return nullptr;
                        auto& nm452 = ts452->as<syntax::NamedTypeSyntax>().name;
                        if (!nm452 || nm452->kind != syntax::SyntaxKind::IdentifierName)
                            return nullptr;
                        if (!lawOn(452, "R11U452_TFCLSARRELEM_OFF"))
                            return nullptr;
                        auto* c452 = s.MakeClass_typespec();
                        if (auto ci452 = classDefnMap.find(&lf452); ci452 != classDefnMap.end())
                            c452->Class_defn(ci452->second);
                        else
                            pendingClassTsLink.push_back({c452, &lf452});
                        setLoc(c452, ts452->sourceRange());
                        // § tfClsArrElemNamedOutsidePkgCls452v (v11u452,
                        // R11V452_TFCLSARRNAME_OFF; cases
                        // tools/probe/v11u452repro/cases/VC) — in a
                        // subroutine that is neither a class method nor a
                        // package subroutine (a module, interface, program,
                        // generate-block or $unit task or function) the
                        // element class_typespec carries the written name
                        // (golden VC/vc01, vc08, vc12 to vc17 `class_typespec
                        // (C)`); in a package free subroutine or a class
                        // method it stays unnamed (vc02, CA/ca01, vc10).
                        if (body.asSymbol().kind != SymbolKind::ClassType &&
                            body.asSymbol().kind != SymbolKind::Package &&
                            fixOn(452, "R11V452_TFCLSARRNAME_OFF")) {
                            c452->VpiName(nm452->as<syntax::IdentifierNameSyntax>()
                                              .identifier.valueText());
                            lawTrace(452, "tfClsArrElemNamedOutsidePkgCls452v",
                                     std::string(v452.name));
                        }
                        lawTrace(452, "tfLocalClassArrElemClassTs452", std::string(v452.name));
                        return c452;
                    };
                    // § declArrayElemTsIsWrittenKeyword126 — Surelog's
                    // `compileBuiltinTypespec` dispatch, asked of the WRITTEN
                    // base-type KEYWORD instead of the element's integral
                    // shape.  This arm answers `string` / `real` / `shortreal`
                    // / `chandle` / `event` / `byte` / `shortint` / `longint`
                    // / `integer` / `time` (and `int`, with the object it
                    // already had); `logic` / `reg` / `bit` and every NAMED
                    // type fall through to the two arms below unchanged.  Law
                    // + Surelog citations: EmitHelpers.h.
                    // § fixArrLocalNamedAggElemTs480 (r11u480,
                    // R11U480_FIXARRAGG_OFF; cases
                    // tools/probe/r11u480repro/cases/FA; the v11u478 residues
                    // VM/vm04, vm11 to vm13, vm16, vm17 and r11u478 AM/am08) --
                    // a FIXED-SIZE array local of a subroutine whose element is
                    // written as the NAME of a struct, union or enum typedef
                    // (`op_t acc[2];`, packed or unpacked) types its element
                    // on the typedef's own typespec in golden: Surelog's
                    // compileVariable hands the declaration's data type to
                    // CompileType, which resolves the name to the typedef's
                    // typespec and wraps it in the array_typespec, the same
                    // object bound by the element variable's ref_typespec
                    // (golden struct_typespec (op_t) 3:11 on both refs),
                    // where the vector branch below minted a located
                    // logic_typespec (bit_typespec for a two-state enum) over
                    // the written name and listed it as an orphan of the
                    // design.  The shared typedef object is taken (the one
                    // the queue and dynamic branch makeQueueDynArrayVar already
                    // reaches through makeTypespec), never stamped here.
                    UHDM::typespec* sh480 = nullptr;
                    auto fixArrNamedAggElemTs480 = [&]() -> UHDM::typespec* {
                        // An import clone's local abstained here in pass
                        // 480: golden's deep clone hangs a private copy of
                        // the struct off the clone's ref_typespec; pass 482
                        // takes the shared object below and makes that copy
                        // design-final (§ cloneFixArrAggElemShared482).
                        if (!lawOn(480, "R11U480_FIXARRAGG_OFF"))
                            return nullptr;
                        // § cloneFixArrAggElemShared482 (r11u482,
                        // R11U482_CLONEFIXAGG_OFF; cases
                        // tools/probe/r11u482repro/cases/CI) -- the import
                        // clone half: in an importer's copy the element takes
                        // the shared typedef object too, and the design-final
                        // drains give the copy its private struct or union
                        // (§ cloneAggLocalOwnCopy241 on the element variable,
                        // § cloneArrElemAggOwnCopy482 on the array_typespec's
                        // element, § cloneOwnCopyInstHomeTop482 their
                        // instance), golden's DeepClone copy under each
                        // reference (r11u480 FA/fa16, v11u478 VM/vm04).
                        // Abstains for an enum (its copy's base and
                        // constants are not modelled by those drains: CI/ci03)
                        // and for a typedef of another package than the
                        // subroutine's (§ 241's drain does not copy those:
                        // CI/ci16, v11u478 VM/vm12).
                        bool clone482 = importCopyTsInst || pkgImportCloneEmit;
                        if (clone482 && !lawOn(482, "R11U482_CLONEFIXAGG_OFF"))
                            return nullptr;
                        const Type& el480 =
                            arrayElemLeaf(fmv.getDeclaredType()->getType());
                        if (el480.kind != SymbolKind::TypeAlias)
                            return nullptr;
                        auto k480 = el480.getCanonicalType().kind;
                        if (k480 != SymbolKind::PackedStructType &&
                            k480 != SymbolKind::UnpackedStructType &&
                            k480 != SymbolKind::PackedUnionType &&
                            k480 != SymbolKind::UnpackedUnionType &&
                            k480 != SymbolKind::EnumType)
                            return nullptr;
                        if (clone482) {
                            if (k480 == SymbolKind::EnumType)
                                return nullptr;
                            auto pkgOf482 = [](const Scope* sc) -> const Symbol* {
                                for (; sc; sc = sc->asSymbol().getParentScope())
                                    if (sc->asSymbol().kind == SymbolKind::Package)
                                        return &sc->asSymbol();
                                return nullptr;
                            };
                            auto* tp482 = pkgOf482(el480.getParentScope());
                            if (!tp482 || tp482 != pkgOf482(fmv.getParentScope()))
                                return nullptr;
                            // a struct declared in a class (`typedef K::op_t
                            // op2_t;`, v11u478 VM/vm14): golden's clone binds
                            // its element differently (§ 478's class
                            // abstention), so the element keeps pristine's
                            for (auto* cs482 = el480.getCanonicalType().getParentScope(); cs482;
                                 cs482 = cs482->asSymbol().getParentScope()) {
                                if (cs482->asSymbol().kind == SymbolKind::ClassType)
                                    return nullptr;
                                if (cs482->asSymbol().kind == SymbolKind::Package)
                                    break;
                            }
                        }
                        auto* t480 = sharedAliasTs(el480);
                        if (t480 && clone482)
                            lawTrace(482, "cloneFixArrAggElemShared482",
                                     std::string(fmv.name) + " " +
                                         std::string(el480.name));
                        if (t480)
                            lawTrace(480, "fixArrLocalNamedAggElemTs480",
                                     std::string(fmv.name) + " " +
                                         std::string(el480.name));
                        return t480;
                    };
                    const syntax::SyntaxNode* tsynK126 =
                        fmv.getDeclaredType()->getTypeSyntax();
                    if (auto* kwTs126 = writtenKeywordElemTs126(
                            s, tsynK126, leaf->isSigned())) {
                        // The SAME span the int arm below already took: the
                        // keyword token itself, which is the node Surelog's
                        // populateCoreMembers spans these typespecs over.
                        setLoc(kwTs126, tsynK126->getFirstToken().range());
                        // § tfLocalArrSignedElemSpan531 — a WRITTEN signing
                        // keyword (`int unsigned p [R];`) is part of the
                        // element int_typespec's span: golden 3:5-3:17 where
                        // ours stopped after `int` (grid
                        // tools/probe/r11u531repro/cases/fl, every
                        // `int unsigned` cell: module, interface, task and
                        // package subroutines alike).
                        // Surelog: CompileType.cpp:1183-1216
                        // compileBuiltinTypespec spans every integer atom
                        // `populateCoreMembers(type, isSigned ? type : sign)`:
                        // the span runs through the signing keyword only when
                        // it is `unsigned`; a written `signed` leaves the
                        // keyword's own span, and `time` (:1218-1222) never
                        // takes the sign.  v11u531 (fixOn R11V531_SIGNSPAN_OFF,
                        // tools/probe/v11u531repro/cases/vf): the implementer's
                        // arm took any written signing on `int` only; golden
                        // spans `int signed` 3:5-3:8 (vf05) and `byte` /
                        // `shortint` / `longint` / `integer unsigned` through
                        // `unsigned` (vf06-vf09).
                        bool fix531 = fixOn(531, "R11V531_SIGNSPAN_OFF");
                        auto sgnK531 = [&]() -> bool {
                            auto k = tsynK126->kind;
                            if (!fix531)
                                return k == syntax::SyntaxKind::IntType &&
                                       tsynK126->as<syntax::IntegerTypeSyntax>()
                                           .signing.valid();
                            if (k != syntax::SyntaxKind::IntType &&
                                k != syntax::SyntaxKind::IntegerType &&
                                k != syntax::SyntaxKind::ByteType &&
                                k != syntax::SyntaxKind::ShortIntType &&
                                k != syntax::SyntaxKind::LongIntType)
                                return false;
                            return tsynK126->as<syntax::IntegerTypeSyntax>()
                                       .signing.kind ==
                                   parsing::TokenKind::UnsignedKeyword;
                        };
                        if (sgnK531() &&
                            lawOn(531, "R11U531_TFARRSIGNSPAN_OFF")) {
                            setLoc(kwTs126, tsynK126->sourceRange());
                            lawTrace(531, "§ tfLocalArrSignedElemSpan531",
                                     std::string(fmv.name));
                        }
                        elemTs = kwTs126;
                    }
                    else if (leaf->getCanonicalType().kind ==
                        SymbolKind::PredefinedIntegerType) {
                        auto* its = s.MakeInt_typespec();
                        its->VpiSigned(leaf->isSigned());
                        if (auto tsyn3 = fmv.getDeclaredType()->getTypeSyntax())
                            setLoc(its, tsyn3->getFirstToken().range());
                        elemTs = its;
                    }
                    // § tfLocalClassArrElemClassTs452 (r11u452,
                    // R11U452_TFCLSARRELEM_OFF; cases
                    // tests/probe/r11u452repro/cases/CA) — a fixed-size array
                    // local of a CLASS type in a subroutine body (`task body;
                    // bus_seq_base seq_array[4];`, uvm_generation_seq's
                    // rand_order_seq::body) gets, as the element typespec of
                    // both the reg and the array_typespec, an UNNAMED
                    // class_typespec over the written type name carrying
                    // vpiClassDefn and no vpiInstance (golden CA/ca01 to
                    // ca04, ca06), where the vector branch below wrote a
                    // logic_typespec.  A class written through a typedef or
                    // with parameters abstains.
                    else if ((cls452 = clsArrElemTs452(fmv, *leaf))) {
                        elemTs = cls452;
                    }
                    else if ((sh480 = fixArrNamedAggElemTs480())) {
                        elemTs = sh480;
                    }
                    else {
                        // A packed-vector leaf (reg [3:0]) gets a LOCATED
                        // logic_typespec spanning the element-type syntax with
                        // its packed range (Surelog) — not a bare loc-less ts.
                        // A TWO-STATE leaf (`bit ub [2]`) gets a bit_typespec
                        // instead, exactly like makeTypespec's own unpacked-
                        // leaf rule (AllPackageSignal's `bit unused_bit [..]`).
                        auto& lct = leaf->getCanonicalType();
                        UHDM::logic_typespec* lts = nullptr;
                        UHDM::bit_typespec* bts = nullptr;
                        if (lct.isIntegral() && !lct.isFourState())
                            bts = s.MakeBit_typespec();
                        else
                            lts = s.MakeLogic_typespec();
                        UHDM::typespec* ets =
                            lts ? (UHDM::typespec*)lts : (UHDM::typespec*)bts;
                        if (auto tsyn3 = fmv.getDeclaredType()->getTypeSyntax()) {
                            auto sr3 = tsyn3->sourceRange();
                            setLoc(ets, sr3);
                            if (lct.kind == SymbolKind::PackedArrayType) {
                                auto pr3 = lct.as<PackedArrayType>().range;
                                std::vector<DimSpan> spans3;
                                if (sr3.start() != SourceLocation::NoLocation)
                                    spans3 = scanDimSpans(
                                        std::string(rawText(sr3)), sr3.start());
                                const DimSpan* ds3 =
                                    spans3.empty() ? nullptr : &spans3.back();
                                auto* rng3 = s.MakeRange();
                                rng3->VpiParent(ets);
                                if (ds3)
                                    setLoc(rng3, ds3->range);
                                // A SYMBOLIC element bound (`logic [WIDTH-1:0]
                                // set_clear[2]` in a function) stays UNFOLDED,
                                // exactly like the same declaration without the
                                // unpacked dim — Surelog keeps the WIDTH-1
                                // operation in the element typespec of both
                                // views (rggen_bit_field get_sw_next_value).
                                const syntax::ExpressionSyntax* sl3 = nullptr;
                                const syntax::ExpressionSyntax* sr4 = nullptr;
                                if (tsyn3->kind == syntax::SyntaxKind::LogicType ||
                                    tsyn3->kind == syntax::SyntaxKind::RegType ||
                                    tsyn3->kind == syntax::SyntaxKind::BitType) {
                                    auto& ity3 =
                                        tsyn3->as<syntax::IntegerTypeSyntax>();
                                    if (!ity3.dimensions.empty()) {
                                        auto* dim3 = ity3.dimensions.back();
                                        if (dim3->specifier &&
                                            dim3->specifier->kind ==
                                                syntax::SyntaxKind::
                                                    RangeDimensionSpecifier) {
                                            auto& sel3 =
                                                *dim3->specifier
                                                     ->as<syntax::RangeDimensionSpecifierSyntax>()
                                                     .selector;
                                            if (sel3.kind ==
                                                syntax::SyntaxKind::
                                                    SimpleRangeSelect) {
                                                auto& rss3 =
                                                    sel3.as<syntax::RangeSelectSyntax>();
                                                sl3 = rss3.left;
                                                sr4 = rss3.right;
                                            }
                                        }
                                    }
                                }
                                auto symB3 =
                                    [&](const syntax::ExpressionSyntax* e3)
                                    -> UHDM::expr* {
                                    if (!e3 ||
                                        e3->kind ==
                                            syntax::SyntaxKind::IntegerLiteralExpression)
                                        return nullptr;
                                    return (UHDM::expr*)emitSyntaxExpr(*e3,
                                                                       rng3);
                                };
                                auto mkR3 = [&](int64_t bv,
                                                const SourceRange* bl)
                                    -> UHDM::expr* {
                                    auto* c3 = s.MakeConstant();
                                    std::string d3 = std::to_string(bv);
                                    c3->VpiDecompile(d3);
                                    c3->VpiSize(64);
                                    c3->VpiValue("UINT:" + d3);
                                    c3->VpiConstType(vpiUIntConst);
                                    c3->VpiParent(rng3);
                                    if (bl)
                                        setLoc(c3, *bl);
                                    return c3;
                                };
                                auto* le3 = symB3(sl3);
                                auto* re3 = symB3(sr4);
                                rng3->Left_expr(
                                    le3 ? le3
                                        : mkR3(pr3.left,
                                               ds3 ? &ds3->left : nullptr));
                                rng3->Right_expr(
                                    re3 ? re3
                                        : mkR3(pr3.right,
                                               ds3 ? &ds3->right : nullptr));
                                auto* rvec3 = s.MakeRangeVec();
                                rvec3->push_back(rng3);
                                if (lts)
                                    lts->Ranges(rvec3);
                                else
                                    bts->Ranges(rvec3);
                            }
                        }
                        elemTs = ets;
                    }
                    // A PACKAGE-scope function's locals resolve in the
                    // package, so their element typespecs carry it as
                    // vpiInstance — same rule (and same tsInst) the flat-local
                    // arm below already applies (AllPackageSignal).
                    if (elemTs && tsInst && !elemTs->Instance() && !cls452 &&
                        !sh480)
                        elemTs->Instance(importCopyTsInst ? importCopyTsInst
                                                          : tsInst);
                    // § classScopedTdDeclTsUnsupported11, SITE 4c of 5 —
                    // the FIXED-SIZE declarator array, tf-item form.  grid11
                    // `g8` `a_fx` / `k_fx`.
                    if (auto* uts11 = makeScopedTdUnsupTs11(fmv))
                        elemTs = uts11;
                    // § blockLocalTdDeclIsRefVarUnsupported155, SITE 5 of 6 —
                    // the FIXED-SIZE declarator array, tf-item form (grid155
                    // `tongsFixed` in a module task, both views).
                    else if (auto* uts155 = makeStmtScopeTdUnsupTs155(fmv)) {
                        if (tsInst)
                            uts155->Instance(importCopyTsInst ? importCopyTsInst
                                                              : tsInst);
                        elemTs = uts155;
                    }

                    auto* av = s.MakeArray_var();
                    av->VpiName(fmv.name);
                    av->VpiFullName(afull);
                    av->VpiParent(tf);
                    av->VpiArrayType(vpiStaticArray);
                    setLoc(av, nameSpan(fmv.location, fmv.name));
                    auto* ats = s.MakeArray_typespec();
                    {
                        SourceLocation aEnd = fmv.location + fmv.name.size();
                        if (auto dsyn0 = fmv.getSyntax();
                            dsyn0 && dsyn0->kind == syntax::SyntaxKind::Declarator)
                            for (auto dim0 :
                                 dsyn0->as<syntax::DeclaratorSyntax>().dimensions) {
                                aEnd = dim0->sourceRange().end() - 1;
                                // § tfLocalArrRangeDimEnd275 (r11u275) — a
                                // RANGED unpacked dimension (`int v [0:3];`)
                                // ends AFTER its closing bracket, a SIZE
                                // dimension (`[4]`) before it: the quirk
                                // emitPorts and § deferredPortUnpackedArrayTs
                                // already model, which this subroutine-local
                                // array site applied to every dimension
                                // (golden 59:9-59:16 for `int v [0:3];`, ours
                                // 59:9-59:15; probe cluster N0127:
                                // r10uvm122repro g122_b, g122_d, g122_f,
                                // r10v122repro q1, q7, r10v96repro a4).  Grid
                                // tools/probe/r11u275repro/cases/TA.  Switch
                                // R11U275_TFARRRANGEEND_OFF.
                                if (dim0->specifier &&
                                    dim0->specifier->kind ==
                                        syntax::SyntaxKind::RangeDimensionSpecifier &&
                                    dim0->specifier
                                            ->as<syntax::RangeDimensionSpecifierSyntax>()
                                            .selector->kind ==
                                        syntax::SyntaxKind::SimpleRangeSelect &&
                                    lawOn(275, "R11U275_TFARRRANGEEND_OFF")) {
                                    aEnd = dim0->sourceRange().end();
                                    lawTrace(275, "TFARRRANGEEND", std::string(fmv.name));
                                }
                            }
                        setLoc(ats, SourceRange(fmv.location, aEnd));
                    }
                    // § procLocalUnpackedBoundKept602 (r11u602,
                    // R11U602_PROCDIMBOUND_OFF) — a subroutine-local
                    // fixed-size array's RANGED unpacked dimension keeps every
                    // non-literal bound as the written expression (golden
                    // `reg [3:0] la [1:-1]` -> operation vpiMinusOp over
                    // constant 1; `[N-1:0]` -> operation over ref_obj N; `[N:0]`
                    // -> ref_obj N), where the module-scope array folds it
                    // (Surelog compiles a procedural declaration's unpacked
                    // dimension with Reduce::No: CompileStmt.cpp:1855-1857 for
                    // a tf item, :1298-1300 with the statement compile's
                    // Reduce::No for a block item; nothing re-reduces it).  The packed range
                    // of the same declaration already kept it (tfContext);
                    // the size form `[N]` is § tfLocalDimSizeSymbolic531's.
                    // Grid tools/probe/r11u602repro/cases/PD.
                    bool pd602 = procLocalUnpackedDim602();
                    procLocalUnpackedDim602() =
                        lawOn(602, "R11U602_PROCDIMBOUND_OFF");
                    auto* arng = buildUnpackedRanges(fmv, ats);
                    procLocalUnpackedDim602() = pd602;
                    if (arng)
                        ats->Ranges(arng);
                    auto* ert = s.MakeRef_typespec();
                    ert->VpiParent(ats);
                    ert->Actual_typespec(elemTs);
                    ats->Elem_typespec(ert);
                    if (sh480 && (importCopyTsInst || pkgImportCloneEmit))
                        g_cloneFixArr482.insert(ats);
                    auto* art = s.MakeRef_typespec();
                    art->VpiFullName(afull);
                    art->VpiParent(av);
                    art->Actual_typespec(ats);
                    av->Typespec(art);
                    // § declArrayElemKindIsDeclKind12, SITE 3 of 4 — the
                    // FIXED-SIZE declarator array, tf-item form.  grid12 `h1`
                    // `a_fx` / `k_fx`.
                    // § ownNamedAliasLocalIsRefVar484 (r11u484,
                    // R11U484_ALIASLOCAL_OFF), the FIXED-SIZE array's element
                    // (golden RV/rv14, v11u482 VF/vf02's home `op2_t acc[2]`):
                    // the element variable is the `ref_var`, the array_var and
                    // its array_typespec stay.
                    const Type* et484 = declArrayElemDeclType12(fmv);
                    const bool al484 =
                        et484 && !pkgImportCloneEmit && !importCopyTsInst &&
                        classTdLocalVarKind10(fmv, et484) == TdLocalVarKind10::Resolved &&
                        ownNamedAliasLocalIsRefVar484(fmv, *et484,
                                                      curPkgEmitSym && !pkgEmitTopView,
                                                      pkgClassTfClone != nullptr &&
                                                          !pkgImportCloneEmit) &&
                        lawOn(484, "R11U484_ALIASLOCAL_OFF");
                    if (al484)
                        lawTrace(484, "ownNamedAliasLocalIsRefVar484_elem",
                                 fullName + " " + std::string(fmv.name));
                    auto* reg = makeDeclArrayElemVar12(s, fmv, *leaf,
                                        stmtScopeTdDegrades155(fmv) || al484);
                    reg->VpiParent(av);
                    setLoc(reg, nameSpan(fmv.location, fmv.name));
                    auto* regRt = s.MakeRef_typespec();
                    regRt->VpiFullName(afull);
                    regRt->VpiParent(reg);
                    regRt->Actual_typespec(elemTs);
                    reg->Typespec(regRt);
                    // § typeParamRetIsRefVar58 — the ONE call site that stamps
                    // vpiSigned AFTER the factory, so the law's "no vpiSigned"
                    // half has to be repeated here or a ref_var would carry a
                    // flag golden never puts on one (v4_contprop's `T qloc [$];`
                    // subroutine-local element: golden ref_var with no
                    // vpiSigned, ours ref_var,S before this guard).
                    // § declArrayElemVarSignedIsAtomKeyword129, SITE 3 of
                    // 4 — the FIXED-SIZE tf block-item array.
                    reg->VpiSigned(
                        declArrayElemVarSigned129(fmv, *leaf) &&
                        !typeParamVarIsRefVar58(*leaf) &&
                        declArrayElemVarKind12(
                            fmv, stmtScopeTdDegrades155(fmv) || al484) ==
                            TdLocalVarKind10::Resolved);
                    auto* rv = s.MakeVariablesVec();
                    rv->push_back(reg);
                    av->Variables(rv);
                    funcMap[&fmv] = av;
                    // § cloneTfFixedArrTsParented253 (R11U253_TFFIXARRTS_OFF):
                    // the subroutine-level FIXED-SIZE twin of
                    // § cloneLocalArrayTsParented241 (the queue / dynamic /
                    // associative locals, makeQueueDynArrayVar) and
                    // § cloneBlockFixedArrTsParented244 (the block-item fixed
                    // arrays, StmtEmit): in an importer's copy the clone's
                    // array_typespec is parented at the local's ref_typespec
                    // (UHDM DeepClone), so its element ref_typespec reads the
                    // local's full name (g193_c_argface: `int shelf193[4];` in
                    // Jetty193's copies of c6_select193 and c8_block193).
                    // Parented by § 241's design-final drain, with its guard.
                    if (pkgImportCloneEmit &&
                        lawOn(253, "R11U253_TFFIXARRTS_OFF")) {
                        g_cloneArrTs241.push_back({ats, art});
                        lawTrace(253, "cloneTfFixedArrTsParented253", afull);
                    }
                    // A foreach over this array binds THIS array_typespec —
                    // both for the iterated-array ref (which used to mint a
                    // fresh unlocated one) and for the loop variables.
                    arrayVarArrayTs[&fmv] = ats;
                    tfLocalArrayTs9[&fmv] = ats;
                    fvars->push_back(av);
                    continue;
                }
                std::string vfull = fullName + sep + std::string(fmv.name);
                bool hasInit = fmv.getDeclaredType()->getInitializer() != nullptr;
                // A local declared via a NAMED typedef (box_t result) is a
                // body-BLOCK member in Surelog's model: name-loc, no
                // vpiAutomatic, re-parented to the body begin after the body
                // emits. Builtin-typed locals (reg/integer/logic) stay at the
                // function with the type-span loc + vpiAutomatic.
                bool namedTypeLocal = false;
                if (!hasInit && !pkgScope)
                    if (auto tsyn0 = fmv.getDeclaredType()->getTypeSyntax())
                        namedTypeLocal = tsyn0->kind == syntax::SyntaxKind::NamedType;
                // § builtinClassLocalUnsupportedBeforeClassPhase115 — the law
                // is in UhdmExporter.h with its Surelog citations.  Computed
                // HERE, ahead of the typespec, because the FOURTH conjunct is
                // a NEGATIVE one this site owns: an IN-BODY class method's
                // body local is compiled in Surelog's LATER class pass, sees
                // the registered builtin and keeps `class_var` + an UNNAMED
                // `class_typespec` — which is already ours (grid cell `kp`,
                // both views, byte-identical on both sides).  `classScope &&
                // !oob` is exactly that case; it is the same pair
                // § pkgVarBindsOnlyThroughInstance88 reads for
                // `inBodyClassMethod88` and the same pair that leaves `tsInst`
                // null, so the gate and the instance can never drift apart.
                // ...and the VIEW conjunct: a GENERATE SCOPE's subroutine is
                // built during ELABORATION, after the builtin classes are
                // registered, so its body local RESOLVES (grid cell `gtp`, a
                // generate-block TASK).  `genScope` is `m->UhdmType() ==
                // uhdmgen_scope` — the DEF listing builds no gen_scope at all.
                const std::string_view stdBi115 =
                    (genScope || (classScope && !oob))
                        ? std::string_view{}
                        : builtinStdClassToken115(fmv.getDeclaredType());
                // A VECTOR-typedef block-local binds a fresh NAMED clone (at
                // the typedef target syntax, with a Typedef_alias ref to the
                // shared typedef and its own unfolded ranges) instead of the
                // shared typedef itself.
                UHDM::typespec* vts = nullptr;
                if (namedTypeLocal) {
                    auto& vdt = fmv.getDeclaredType()->getType();
                    if (vdt.kind == SymbolKind::TypeAlias) {
                        if (auto it0 = typedefTs.find(&vdt);
                            it0 != typedefTs.end() &&
                            it0->second->UhdmType() == UHDM::uhdmlogic_typespec) {
                            const syntax::SyntaxNode* targetSyn = nullptr;
                            if (auto asyn = vdt.as<TypeAliasType>().getSyntax())
                                if (asyn->kind ==
                                    syntax::SyntaxKind::TypedefDeclaration)
                                    targetSyn = asyn->as<
                                                    syntax::TypedefDeclarationSyntax>()
                                                    .type;
                            bypassTypedefShare = true;
                            // § pkgTdRangeViewFold18 (see below): the clone
                            // mirrors its own view's listing.
                            tfContext = true;
                            bool savedNb18 = tdCloneRefNoBind18;
                            if (auto* vta18 = pkgHomedTdAlias18(vdt)) {
                                tfContext = pkgTdOwnDefView(*vta18);
                                tdCloneRefNoBind18 = true;
                            }
                            auto* cl = makeTypespec(fmv, targetSyn);
                            tdCloneRefNoBind18 = savedNb18;
                            tfContext = false;
                            bypassTypedefShare = false;
                            cl->VpiName(vdt.name);
                            auto* art = s.MakeRef_typespec();
                            art->VpiFullName(std::string(vdt.name));
                            art->VpiParent(cl);
                            art->Actual_typespec(it0->second);
                            ((UHDM::logic_typespec*)cl)->Typedef_alias(art);
                            vts = cl;
                        }
                    }
                }
                if (!vts) {
                    tfContext = true;
                    // § pkgTdRangeViewFold18.  A local declared with a PACKAGE
                    // TYPEDEF (`pt loc_p;`) inherits the TYPEDEF's range, and
                    // that range is view-dependent: symbolic only in the
                    // typedef's home package DEF listing.  A local that WRITES
                    // its own range keeps the S3 rule below unchanged.
                    bool savedNb18 = tdCloneRefNoBind18;
                    if (auto* lta18 = pkgHomedTdAlias18(
                            fmv.getDeclaredType()->getType())) {
                        tfContext = pkgTdOwnDefView(*lta18);
                        tdCloneRefNoBind18 = true;
                    }
                    // § r10fsv3 S3.  A body-local's own type range is bound the
                    // same way a return/arg range is: `logic [NrMaxRules-1:0]
                    // pass;` inside a package function keeps the unfolded op
                    // tree, and its ref_obj carries vpiActual = the package
                    // param's folded constant.  The subroutine (not the
                    // package) is the lookup scope so a same-named body local
                    // shadows, and the constant is THIS VIEW's.
                    auto* savedTfS3 = tfTypeScope;
                    bool savedTfV3 = tfTypeScopeViewLocal;
                    if (pkgScope && !classScope && !tfTypeScope) {
                        tfTypeScope = &sub;
                        tfTypeScopeViewLocal = true;
                    }
                    // § tfItemLocalClassTsNamedByCompileTypespec142 — the
                    // PRODUCTION, handed to the one arm that needs it.  Read
                    // ONLY by TypeEmit's class-handle arm, where it narrows
                    // § localClassTsUnnamed15's same-component suppression; the
                    // law and its Surelog citations are in UhdmExporter.h.
                    // `blockItems9` is the production selector this loop
                    // already computed, so the gate cannot drift from the
                    // shape the rest of the loop models.
                    // VERIFIER FIX (r10v142) —
                    // § tfItemLocalClassTsNotAConstructor142v.
                    // A CLASS CONSTRUCTOR IS NEVER THE
                    // TF-ITEM PRODUCTION, whatever its header looks like:
                    // Surelog compiles a constructor body through
                    // `CompileHelper::compileClassConstructorDeclaration`
                    // (CompileStmt.cpp:2165), which never reaches
                    // `compileTfPortDecl`'s `paBlock_item_declaration` arm at
                    // all, so the local's typespec stays `compileVariable`'s
                    // unnamed fallback even for a PAREN-LESS `function new;`.
                    // `blockItems9` only reads the port-list paren, so without
                    // this term the gate calls `function new;` TF-ITEM and
                    // NAMES a local golden leaves anonymous.
                    // MEASURED (verifier arms v142_a_ctor / v142_d_ctor2, both
                    // views): four RIGHT->WRONG cells without this term —
                    // `Cv1142::new` 14:7, `Bv4142::new` 12:7,
                    // `Dv4142::new` (an extended class) 18:7 and a MODULE
                    // class's `Mc4142::new` 43:7 — all golden-anonymous, all
                    // named by the ungated gate.  Zero with it.
                    // CONSTRUCTOR-NESS IS SLANG'S OWN FLAG, NOT THE NAME
                    // (§ ctorNoVars71's lesson): an ESCAPED identifier is
                    // exempt from keyword rules, so `function void \new ;` is
                    // an ORDINARY paren-less method whose locals golden DOES
                    // name — arm v142_d_ctor2 cells 24:7 / 25:7, WRONG->RIGHT
                    // under this fix and RIGHT->WRONG under a `sub.name ==
                    // "new"` test.
                    bool savedTfi142 = tfItemLocalClassTs142;
                    // § tfItemLocalDeclaredAsData502 retires this name in
                    // v1.88: the listed local is compileDataDeclaration's
                    // compileVariable result (CompileStmt.cpp:1809-1811), whose
                    // class typespec is unnamed like the block-item one (grid
                    // TA ta22); the compileTypespec `ts` reaches only a variable
                    // that declaration did not produce (:1812-1823).
                    tfItemLocalClassTs142 =
                        !blockItems9 && !tfDecl502 &&
                        (sub.flags & MethodFlags::Constructor) ==
                            MethodFlags::None;
                    // § impCloneDeclRangeNoBind200, SITE 2 of 2 — the BODY
                    // LOCAL.  Same clone, same pre-late-binding state (grid
                    // arm A `loc1`, arm C `mloc`).
                    impCloneDeclRangeNoBind200 = pkgImportCloneEmit;
                    vts = makeTypespec(fmv);
                    impCloneDeclRangeNoBind200 = false;
                    tfItemLocalClassTs142 = savedTfi142;
                    tdCloneRefNoBind18 = savedNb18;
                    tfTypeScope = savedTfS3;
                    tfTypeScopeViewLocal = savedTfV3;
                    tfContext = false;
                }
                // A RANGED-typedef local (logic4 [1:0] out): the outer ts
                // carries an Elem ref -> a fresh NAMED typedef clone
                // (Typedef_alias -> shared), like the ranged-typedef ARG /
                // RETURN paths (74f18de).
                if (vts && vts->UhdmType() == UHDM::uhdmlogic_typespec &&
                    !((UHDM::logic_typespec*)vts)->Elem_typespec()) {
                    auto& vdt2 = fmv.getDeclaredType()->getType();
                    if (vdt2.kind == SymbolKind::PackedArrayType) {
                        auto& el2 = vdt2.as<PackedArrayType>().elementType;
                        if (auto it1 = typedefTs.find(&el2);
                            el2.kind == SymbolKind::TypeAlias &&
                            it1 != typedefTs.end() &&
                            it1->second->UhdmType() ==
                                UHDM::uhdmlogic_typespec) {
                            auto& elAl2 = el2.as<TypeAliasType>();
                            const syntax::SyntaxNode* tgt2 = nullptr;
                            if (auto asyn2 = elAl2.getSyntax())
                                if (asyn2->kind ==
                                    syntax::SyntaxKind::TypedefDeclaration)
                                    tgt2 = asyn2
                                               ->as<syntax::
                                                        TypedefDeclarationSyntax>()
                                               .type;
                            bypassTypedefShare = true;
                            auto* cl2 = makeTypespec(elAl2, tgt2);
                            bypassTypedefShare = false;
                            cl2->VpiName(elAl2.name);
                            auto* art2 = s.MakeRef_typespec();
                            art2->VpiFullName(std::string(elAl2.name));
                            art2->VpiParent(cl2);
                            art2->Actual_typespec(it1->second);
                            ((UHDM::logic_typespec*)cl2)->Typedef_alias(art2);
                            auto* ert2 = s.MakeRef_typespec();
                            ert2->VpiParent(vts);
                            ert2->Actual_typespec(cl2);
                            ((UHDM::logic_typespec*)vts)->Elem_typespec(ert2);
                            // The outer ts owns its [N:M] range (UINT bounds).
                            if (!((UHDM::logic_typespec*)vts)->Ranges()) {
                                auto pr2 = vdt2.as<PackedArrayType>().range;
                                auto* rng2 = s.MakeRange();
                                rng2->VpiParent(vts);
                                // Range/bounds anchor at the dim tokens.
                                std::vector<DimSpan> vSpans;
                                {
                                    SourceLocation vS = fmv.location;
                                    if (auto tsy2 = fmv.getDeclaredType()
                                                        ->getTypeSyntax())
                                        vS = tsy2->sourceRange().start();
                                    if (vS < fmv.location)
                                        vSpans = scanDimSpans(
                                            std::string(rawText(SourceRange(
                                                vS, fmv.location))),
                                            vS);
                                }
                                const DimSpan* vds =
                                    vSpans.empty() ? nullptr : &vSpans[0];
                                if (vds)
                                    setLoc(rng2, vds->range);
                                auto mkB3 = [&](int64_t vv,
                                                const SourceRange* bl)
                                    -> UHDM::expr* {
                                    auto* c3 = s.MakeConstant();
                                    std::string d3 = std::to_string(vv);
                                    c3->VpiDecompile(d3);
                                    c3->VpiSize(64);
                                    c3->VpiValue("UINT:" + d3);
                                    c3->VpiConstType(vpiUIntConst);
                                    c3->VpiParent(rng2);
                                    if (bl)
                                        setLoc(c3, *bl);
                                    return c3;
                                };
                                rng2->Left_expr(mkB3(
                                    pr2.left, vds ? &vds->left : nullptr));
                                rng2->Right_expr(mkB3(
                                    pr2.right, vds ? &vds->right : nullptr));
                                auto* rv2 = s.MakeRangeVec();
                                rv2->push_back(rng2);
                                ((UHDM::logic_typespec*)vts)->Ranges(rv2);
                            }
                        }
                    }
                }
                // § sharedTdRefNoRestamp9, SITE 4 of 4 — the SUBROUTINE-BODY
                // local.  A CLASS-NESTED typedef object is shared with its
                // owning class_defn's vpiTypedef listing and stays unscoped —
                // stamping it here would scope the whole typedef to the
                // referencing class (IOClassStruct).  The predicate lives in
                // ONE place now and every reference site asks it; what THIS
                // site gains is the PACKAGE arm (arm v4 d2_t: our stamp
                // re-pointed the package's ELABORATED listing entry at the def
                // twin).  It keeps the SHIPPED class-scope semantics — ANY
                // kind, `class_typespec` INCLUDED, unlike sites 1-3: narrowing
                // it here moved uvm83's v83_a12 `plain_td` from NONE to the def
                // package, so the shipped answer stays the answer.
                // § classPkgAliasKeepsStamp9v is INCLUDED here (it is neither
                // NotShared nor PkgOther): the pre-law `sharedClassTypedef9`
                // skipped the stamp for ANY class-scope shared typedef, alias
                // of a package typedef included, so this site keeps that.
                const SharedTd9 shLoc9 = sharedTypedefTsRef9(fmv, vts);
                const bool sharedClassTypedef9 =
                    shLoc9 != SharedTd9::NotShared &&
                    shLoc9 != SharedTd9::PkgOther;
                // `m` is the CLASS_DEFN for a method, and a class scope is not
                // a vpiInstance: an out-of-body method's body locals are
                // resolved in the home PACKAGE and carry it, an in-class
                // method's carry nothing. tsInst already encodes exactly that
                // (ApbSlave svunit_testsuite::report's pass_cnt/success_str).
                // § builtinClassLocalUnsupportedBeforeClassPhase115 — when the
                // law fires this `vts` is DISCARDED (the binding below takes a
                // freshly minted unsupported_typespec instead), and stamping a
                // possibly SHARED class_typespec on the way out would be a
                // visible side effect on an object this declaration no longer
                // owns.  Skipping the stamp keeps the change to the two fields
                // the law names.
                if (tsInst && stdBi115.empty() && !sharedClassTypedef9 &&
                    !foreignSharedTs(fmv, vts)) {
                    vts->Instance(importCopyTsInst ? importCopyTsInst : tsInst);
                    if (importCopyTsInst && importCopyTsCollect)
                        importCopyTsCollect->push_back(vts);
                }
                // A packed-array-of-enum local is a packed_array_var (range +
                // enum_var element), anchored at its name and NOT automatic.
                // § structElemLocalVar687: a struct element takes the
                // same form, decided by the written type -- in the
                // block-item production; a TF-ITEM local (`blockItems9`
                // false) keeps its own form and takes the element below
                // (el/f11 against f01).
                // An initialized local keeps its own form as well (its
                // parent is the initializing assignment: el/f09), and so does
                // a package subroutine's over a parameter bound
                // (pkgOpBound687).
                // § pkgSubVarBoundCopy705: a bound § pkgSubOwnBoundRef705
                // wrote lifts the abstention (golden pb/b02, b08, b11).
                const bool route687 = blockItems9 && !hasInit &&
                                      (!pkgOpBound687(vts, fmv.getParentScope()) ||
                                       (pkgSubBoundTs705(vts) &&
                                        lawOn(705, "R11U705_PKGSUBVARBOUND_OFF")));
                UHDM::variables* v = makeEnumArrayVar(
                    vts, vfull, tf,
                    route687 ? &fmv.getDeclaredType()->getType() : nullptr,
                    route687 ? fmv.getDeclaredType()->getTypeSyntax() : nullptr);
                bool isEnumArr = v != nullptr;
                // § classTdLocalVarKindFollowsCompileOrder10, SITE 1 of 2 —
                // the SUBROUTINE-BODY local.  A class-nested typedef whose
                // owning class Surelog has not compiled yet has no typespec
                // when the variable class is picked, so the declaration falls
                // back to a bare `class_var` (scoped spelling) or a bare
                // `ref_var` (bare spelling) while still binding the same
                // typespec.  See EmitHelpers.h for the law, its three
                // questions and the grid cell behind each one.
                //
                // THIS REPLACES the `onDemandClassTypedefs` PROXY, which asked
                // whether OUR OWN emission order had had to build the owner's
                // typedefs on demand.  That proxy is our order, not Surelog's:
                // it MISSED the SeqDriver head (we emit `uvm_resource_types`
                // before `uvm_resource_base`, so the typedef was already
                // registered and no on-demand build happened) and it OVER-FIRED
                // on the bare spelling (grid `g5` `v_inherited_bare`: golden
                // `ref_var`, the proxy's `class_var`).
                // § builtinClassLocalUnsupportedBeforeClassPhase115 — the KIND
                // half: `compileVariable`'s final arm (CompileType.cpp:421).
                // Ahead of § classTdLocalVarKindFollowsCompileOrder10 because
                // that law reasons about a class-nested TYPEDEF's compile
                // order, and this declaration names no typedef at all.
                if (!v && !stdBi115.empty())
                    v = s.MakeRef_var();
                // § blockLocalTdDeclIsRefVarUnsupported155, SITE 1 of 6 (the
                // KIND half) — the SUBROUTINE-BODY local.  A typedef declared
                // as a STATEMENT is registered in NO DesignComponent, so
                // `compileVariable` finds no `getDataType` and no class and
                // takes its final `ref_var` arm (CompileType.cpp:421-431).
                // src/EmitHelpers.h carries the law and the grid155 cell
                // behind each of its three questions.  Asked AFTER the
                // builtin-class arm so that older, separately measured law
                // keeps its own name (`process` / `mailbox` / `semaphore`),
                // and BEFORE r10sd10's, whose typedef lives in a CLASS and
                // can never be this one.
                const bool td155 = !v && stmtScopeTdDegrades155(fmv);
                if (td155)
                    v = s.MakeRef_var();
                if (!v)
                    switch (classTdLocalVarKind10(fmv)) {
                        case TdLocalVarKind10::ClassVar:
                            v = s.MakeClass_var();
                            break;
                        case TdLocalVarKind10::RefVar:
                            v = s.MakeRef_var();
                            break;
                        case TdLocalVarKind10::Resolved:
                            break;
                    }
                // § ownNamedAliasLocalIsRefVar484 (r11u484,
                // R11U484_ALIASLOCAL_OFF): the bare own-component alias local
                // is a `ref_var` in the definition listing (law and cells at
                // the predicate above).  Asked after r10sd10's class branch,
                // which never answers for a package or module typedef.
                if (!v && !pkgImportCloneEmit && !importCopyTsInst &&
                    ownNamedAliasLocalIsRefVar484(fmv, fmv.getDeclaredType()->getType(),
                                                  curPkgEmitSym && !pkgEmitTopView,
                                                  pkgClassTfClone != nullptr &&
                                                      !pkgImportCloneEmit) &&
                    lawOn(484, "R11U484_ALIASLOCAL_OFF")) {
                    v = s.MakeRef_var();
                    lawTrace(484, "ownNamedAliasLocalIsRefVar484", fullName + " " +
                                                                       std::string(fmv.name));
                }
                if (!v) {
                    const Type* lt9 = &fmv.getDeclaredType()->getType();
                    // A TF-ITEM body models an array local by its ELEMENT
                    // variable — the array_var arms above are BLOCK-item only
                    // (probes r10c4_p9/p10) — matching the element typespec
                    // makeTypespec already looks through the dims for.
                    while (!declArr502) {
                        auto& ct9 = lt9->getCanonicalType();
                        if (ct9.kind == SymbolKind::FixedSizeUnpackedArrayType)
                            lt9 = &ct9.as<FixedSizeUnpackedArrayType>()
                                       .elementType;
                        else if (ct9.kind == SymbolKind::QueueType)
                            lt9 = &ct9.as<QueueType>().elementType;
                        else if (ct9.kind == SymbolKind::DynamicArrayType)
                            lt9 = &ct9.as<DynamicArrayType>().elementType;
                        // § assocLocalArrayVar40's TF-ITEM negative: the
                        // ASSOCIATIVE spelling is modelled by its element too
                        // (t57a's paren-less `function void iNoParen57; int
                        // npa[key57];` is an int_var in golden, and was a
                        // logic_var here because this drill stopped short of
                        // the assoc arm while makeTypespec did not).
                        else if (ct9.kind == SymbolKind::AssociativeArrayType)
                            lt9 = &ct9.as<AssociativeArrayType>().elementType;
                        else
                            break;
                    }
                    v = makeReturnVar(s, *lt9);
                    // § atomVarSignedWritten68, site 4 of 7 — a subroutine BODY
                    // LOCAL (arm a1 t_loc / t_loci / t_tsk / t_mfloc, arm a5
                    // 22:13 ex_loc).  GATED ON `lt9 == decl9`: when the loop
                    // above DESCENDED into an array element, the object is an
                    // element var and its signedness is
                    // § arrayVarSignedWritten8 / § arrayElemTsSignedParented9
                    // territory, measured there and not here.
                    if (lt9 == &fmv.getDeclaredType()->getType())
                        clearNamedAtomSigned68(v, *lt9);
                }
                v->VpiName(fmv.name);
                v->VpiFullName(vfull);
                v->VpiParent(tf);
                bool blockLocal = isEnumArr || namedTypeLocal;
                // § namedTypeLocalTfItemOutsideClass426 (r11u426; sv-tests
                // generated/hdlconv_std2017/hdlconvertor_std2017_p179.sv,
                // cases tests/probe/r11u426repro/cases/CV) — the
                // block-member model above for a NAMED-type local (a
                // typedef or a class name, `box_t r;`, `A a1;`) holds in a
                // CLASS method only (case CV/cv11).  In the tf-item form
                // (`blockItems9` false: a function written without a port
                // list) of a $unit, module or interface subroutine golden
                // compiles it through compileTfPortDecl's block-item branch like
                // every other tf item (Surelog CompileStmt.cpp, the
                // `var->VpiAutomatic(!is_static)` branch): located at its DATA
                // TYPE (`A` 6:3-6:4, `p::C` 8:3-8:7, `C #(4)` 6:3-6:9),
                // vpiAutomatic set and listed on the function, not moved to
                // the body block (cases cv01-cv04, cv06-cv09, cv12-cv16:
                // class, parameterized and package-scoped class, class and
                // struct, enum and vector typedefs).  The typespec it binds
                // is unchanged.  Switch R11U426_NAMEDTFITEM_OFF.
                if (namedTypeLocal && !isEnumArr && !blockItems9 && !classScope &&
                    lawOn(426, "R11U426_NAMEDTFITEM_OFF")) {
                    blockLocal = false;
                    lawTrace(426, "namedTypeLocalTfItemOutsideClass426", vfull);
                }
                // Initialized locals anchor at the name (and are later
                // re-parented at their init assignment, without the
                // automatic flag).
                // § tfItemInitLocalAtType209 (r11u209, BuildUVMPkg #22454 /
                // #22460: `static bit first = 1;` and `uvm_cmdline_processor
                // clp = ...` in the paren-less `function void
                // uvm_component::m_set_cl_verb;`) — a subroutine in the
                // TF-ITEM form (`blockItems9` false: a function written
                // without a port list, or any subroutine whose body declares
                // a port) declares its locals as tf items, and Surelog's
                // tf-item arm (CompileStmt.cpp, the `paBlock_item_declaration`
                // branch of the tf-item loop) locates each variable with
                // compileVariable at its DATA TYPE whether or not it is
                // initialised (golden bit_var `first` 41170:10-13 at `bit`,
                // not the name; grid LV l01 l02 l04 l07, and l08 a task with
                // a body `input`); a block-item local (a paren-less task with
                // no body port, l05) stays at the name.  Grid
                // tools/probe/r11u209repro/cases/LV.  Switch
                // R11U209_TFINITTYPE_OFF.
                bool initAtType209 =
                    hasInit && !blockLocal && !blockItems9 &&
                    lawOn(209, "R11U209_TFINITTYPE_OFF");
                if (initAtType209)
                    lawTrace(209, "tfItemInitLocalAtType209", std::string(fmv.name));
                if (blockLocal || (hasInit && !initAtType209) || blockItems9 ||
                    tfNameSpan502) {
                    // BLOCK-item locals anchor at the NAME token; the tf_item
                    // form keeps the declared-type span.
                    setLoc(v, nameSpan(fmv.location, fmv.name));
                }
                else if (auto dt = fmv.getDeclaredType()) {
                    if (auto tsyn2 = dt->getTypeSyntax()) {
                        auto sr = tsyn2->sourceRange();
                        // An IMPLICIT type carrying a signing keyword
                        // (function signed [3:0] f) anchors at the signing
                        // token alone, exactly like its typespec — Surelog.
                        if (tsyn2->kind == syntax::SyntaxKind::ImplicitType) {
                            auto& its2 =
                                tsyn2->as<syntax::ImplicitTypeSyntax>();
                            if (its2.signing.valid())
                                sr = its2.signing.range();
                        }
                        if (sr.start() != SourceLocation::NoLocation)
                            setLoc(v, sr);
                    }
                }
                // A packed-array-of-VECTOR local carries the ARRAY range
                // (dim-token locs) and a bare logic_var element (Surelog).
                if (v->UhdmType() == UHDM::uhdmpacked_array_var &&
                    !((UHDM::packed_array_var*)v)->Ranges()) {
                    auto& lct9 =
                        fmv.getDeclaredType()->getType().getCanonicalType();
                    if (lct9.kind == SymbolKind::PackedArrayType) {
                        auto pr9 = lct9.as<PackedArrayType>().range;
                        SourceLocation tS9 = fmv.location;
                        if (auto tsyn9 = fmv.getDeclaredType()->getTypeSyntax())
                            tS9 = tsyn9->sourceRange().start();
                        std::vector<DimSpan> spans9;
                        if (tS9 < fmv.location)
                            spans9 = scanDimSpans(
                                std::string(
                                    rawText(SourceRange(tS9, fmv.location))),
                                tS9);
                        auto* rng9 = s.MakeRange();
                        rng9->VpiParent(v);
                        const DimSpan* ds9 =
                            spans9.empty() ? nullptr : &spans9[0];
                        if (ds9)
                            setLoc(rng9, ds9->range);
                        auto mkL9 = [&](int32_t bv,
                                        const SourceRange* bl) -> UHDM::expr* {
                            auto* c9 = s.MakeConstant();
                            c9->VpiDecompile(std::to_string(bv));
                            c9->VpiSize(64);
                            c9->VpiValue("UINT:" + std::to_string(bv));
                            c9->VpiConstType(vpiUIntConst);
                            c9->VpiParent(rng9);
                            if (bl)
                                setLoc(c9, *bl);
                            return c9;
                        };
                        rng9->Left_expr(mkL9(pr9.left,
                                             ds9 ? &ds9->left : nullptr));
                        rng9->Right_expr(mkL9(pr9.right,
                                              ds9 ? &ds9->right : nullptr));
                        auto* rvec9 = s.MakeRangeVec();
                        rvec9->push_back(rng9);
                        ((UHDM::packed_array_var*)v)->Ranges(rvec9);
                        // § structElemLocalVar687: a TF-ITEM local's struct
                        // element
                        UHDM::variables* ev9 = structElemVar687(
                            vts, fmv.getDeclaredType()->getType(),
                            fmv.getDeclaredType()->getTypeSyntax(), vfull);
                        if (!ev9)
                            ev9 = s.MakeLogic_var();
                        ev9->VpiParent(v);
                        ev9->VpiFullName(vfull);
                        auto* elems9 = s.MakeAnyVec();
                        elems9->push_back(ev9);
                        ((UHDM::packed_array_var*)v)->Elements(elems9);
                    }
                }
                auto* vrt = s.MakeRef_typespec();
                vrt->VpiFullName(vfull);
                vrt->VpiParent(v);
                v->Typespec(vrt);
                // § varImplicitTypeLocal666, SITE 2 of 2 — the SUBROUTINE-BODY
                // local in the block-item form (StmtEmit.cpp carries the law).
                {
                    SourceRange sp666;
                    bool sg666 = false;
                    if (blockItems9 && v->UhdmType() == UHDM::uhdmlogic_var &&
                        varImplicitTs666(fmv.as<ValueSymbol>(), sp666, sg666) &&
                        lawOn(666, "R11U666_VARIMPLICIT_OFF")) {
                        setLoc(vrt, sp666);
                        if (sg666)
                            v->VpiSigned(true);
                        lawTrace(666, "§ varImplicitTypeLocal666", "subroutine " + vfull);
                    }
                }
                // § classScopedTdDeclTsUnsupported11, SITE 1 of 5 — the
                // SUBROUTINE-BODY local.  `Owner::td` never reaches a class
                // through Surelog's compileTypespec, so the declaration keeps
                // the catch-all placeholder unless `td` CLAIMED its target's
                // typespec slot; EmitHelpers.h carries the law and the grid11
                // cell behind each of its four questions.  Applied to the
                // BINDING and nothing else: the variable's own class, span and
                // parent are § classTdLocalVarKindFollowsCompileOrder10's and
                // are already golden-exact.
                // § oobClassTypeParamLocalUnsupported105 — see the law
                // and its whole grid at the lambda above.  Only the KIND, the
                // NAME and the INSTANCE move; the variable's own class, span
                // and parent stay § classTdLocalVarKindFollowsCompileOrder10's.
                // FENCED to the SCALAR spelling: an array local's placeholder
                // lives on the ELEMENT `ref_var`, which is not this site.
                std::string_view oobTpLoc105;
                if (oob)
                    if (auto* ldt105 = fmv.getDeclaredType()) {
                        auto& lct105 =
                            ldt105->getType().getCanonicalType();
                        bool arr105 =
                            lct105.kind ==
                                SymbolKind::FixedSizeUnpackedArrayType ||
                            lct105.kind == SymbolKind::QueueType ||
                            lct105.kind == SymbolKind::DynamicArrayType ||
                            lct105.kind == SymbolKind::AssociativeArrayType;
                        if (!arr105)
                            if (auto* lsyn105 = ldt105->getTypeSyntax()) {
                                oobTpLoc105 =
                                    oobClassTypeParamName31(lsyn105);
                                if (!oobTpLoc105.empty() &&
                                    oobTpLocalShadowedByTd105(oobTpLoc105))
                                    oobTpLoc105 = {};
                            }
                    }
                // § oobUnitClsTdUnsupported410 — the body-local half (OT ot04).
                if (!oob && unitOobFn402)
                    if (auto* ldt410 = fmv.getDeclaredType())
                        if (auto& lct410 = ldt410->getType().getCanonicalType();
                            !lct410.isUnpackedArray())
                            if (auto* lsyn410 = ldt410->getTypeSyntax())
                                oobTpLoc105 = unitClsTdName410(lsyn410, member);
                // § builtinClassLocalUnsupportedBeforeClassPhase115 — the
                // TYPESPEC half.  Only the KIND, the NAME and the INSTANCE
                // move; the variable's own span, parent, full name and
                // vpiAutomatic stay exactly where the surrounding laws put
                // them.  The instance is the one every other typespec of this
                // subroutine takes (`tsInst` — the declaring PACKAGE for a
                // package function and for an out-of-body method, NOTHING for
                // a module), and an explicit-import COPY keeps the HOME
                // package and joins the def/elab re-point list, exactly as the
                // discarded class_typespec did three dozen lines up.
                if (!stdBi115.empty()) {
                    auto* uts115 = s.MakeUnsupported_typespec();
                    uts115->VpiName(stdBi115);
                    setLoc(uts115,
                           fmv.getDeclaredType()->getTypeSyntax()->sourceRange());
                    if (auto* ui115 = importCopyTsInst ? importCopyTsInst
                                                       : tsInst)
                        uts115->Instance(ui115);
                    if (importCopyTsInst && importCopyTsCollect)
                        importCopyTsCollect->push_back(uts115);
                    vrt->Actual_typespec(uts115);
                }
                else if (!oobTpLoc105.empty()) {
                    auto* uts105 = s.MakeUnsupported_typespec();
                    uts105->VpiName(oobTpLoc105);
                    setLoc(uts105,
                           fmv.getDeclaredType()->getTypeSyntax()->sourceRange());
                    // The package the CLASS is DECLARED in, exactly as
                    // § 31's formals take it (`oobDeclPkg31`), so an
                    // IMPORTER's copy still reads `@uvm_pkg` and a
                    // `$unit`/module home reads NOTHING.
                    if (auto* ui105 = oobDeclPkg31 ? oobDeclPkg31 : tsInst)
                        uts105->Instance(ui105);
                    vrt->Actual_typespec(uts105);
                }
                else if (auto* uts155 =
                             td155 ? makeStmtScopeTdUnsupTs155(fmv) : nullptr) {
                    // § blockLocalTdDeclIsRefVarUnsupported155, SITE 1 of 6
                    // (the TYPESPEC half).  Only the KIND, the NAME and the
                    // SPAN move; the variable's own name, full name, parent,
                    // span and vpiAutomatic stay exactly where the surrounding
                    // laws put them (measured field by field on grid155's
                    // `vInt` / `vStruct`: golden's record carries vpiParent,
                    // vpiTypespec, vpiName, vpiFullName AND NOTHING ELSE).
                    // The instance is the one every other typespec of this
                    // subroutine takes — § scopedTdUnsupTsHomePkgInstance83's
                    // `tsInst`: the home PACKAGE for a package free function
                    // and for an out-of-body method (grid155 `flockVal` /
                    // `perchVal` read `@Hive155`), NOTHING for an in-body one
                    // or a module (`broodVal`, `wingVal`, `initialVal`).
                    if (tsInst) {
                        uts155->Instance(importCopyTsInst ? importCopyTsInst
                                                          : tsInst);
                        if (importCopyTsInst && importCopyTsCollect)
                            importCopyTsCollect->push_back(uts155);
                    }
                    vrt->Actual_typespec(uts155);
                }
                else if (auto* uts11 = makeScopedTdUnsupTs11(fmv)) {
                    // § scopedTdUnsupTsHomePkgInstance83 — THE WALL.  This
                    // placeholder takes the SAME `vpiInstance` the RESOLVED
                    // typespec of this very declaration takes two dozen lines up:
                    // the HOME PACKAGE for an out-of-body class method (`tsInst` ==
                    // `oobHomePkg`) and NOTHING for an in-body one, where `tsInst`
                    // is null and this stamp is inert.  The substitution above
                    // THREW THE STAMP AWAY, and `typespec::Compare` reads
                    // `Instance` — so the discarded pointer was the official head
                    // of all five UVM NE rows (`uvm_sequencer_base.svh:1434:3`
                    // `uvm_resource_types::rsrc_q_t rq`, reached through
                    // `unsupported_typespec::Instance` from golden's ELABORATED
                    // `package uvm_pkg`, which is why the head PRINTED as that
                    // package with `RHS: <null>`: SafeCompare(lhs, nullptr) sets
                    // m_failedLhs to the TARGET and leaves m_failedRhs unset).
                    //
                    // WHY A DUMP READING MISSED IT, EXACTLY.  The visitor prints
                    // a REFERENCED object as ONE identity line and none of its
                    // own fields; only a decompile ROOT gets its fields printed.
                    // Inside the old 1,450,011-line head, this very placeholder
                    // appears as
                    //   \_unsupported_typespec: (uvm_resource_types::rsrc_q_t),
                    //     id:25354, line:1434:3, endln:1434:23
                    // and nothing else — which is literally the "prints one line"
                    // the earlier note here cited when it concluded the object
                    // "carries a vpiName and a span and NOTHING else ... no
                    // vpiInstance".  Decompiled AS A ROOT the same object prints
                    // `|vpiInstance:` and the package under it (measured on
                    // golden #25349/#25354).  So the reading was of the LEAF form,
                    // and the leaf form cannot show this field.
                    //
                    // MEASURED, not generalised: over ALL 36 `Owner::td`-named
                    // placeholders in SimpleUVM's golden, exactly THREE span-groups
                    // carry an instance (496:12, 1260:4, 1434:3) and 33 carry none
                    // — and the three are precisely the OUT-OF-BODY method
                    // declarations (`uvm_reg_block::find_blocks`,
                    // `uvm_sequencer_base::start_phase_sequence`), while every
                    // in-body one (`uvm_resource_pool::set` at 717:5,
                    // `lookup_name` at 868:12, ...) is uninstanced on BOTH sides
                    // already.  `tsInst` IS that distinguisher, so the gate is the
                    // pointer itself and no new predicate is introduced.
                    if (tsInst) {
                        uts11->Instance(importCopyTsInst ? importCopyTsInst
                                                         : tsInst);
                        if (importCopyTsInst && importCopyTsCollect)
                            importCopyTsCollect->push_back(uts11);
                    }
                    vrt->Actual_typespec(uts11);
                }
                // § classScopedTdImportCopyLocalUnsupported198, SITE 1 of 2 —
                // the SUBROUTINE-BODY local.  src/EmitHelpers.h carries the
                // law, the Surelog decode and the grid198 cell behind every
                // one of its clauses.  Only the KIND, the NAME and the
                // INSTANCE move; the variable's own class, span, parent, full
                // name and vpiAutomatic stay exactly where the surrounding
                // laws put them (golden's clone cell is the `ref_var` /
                // `class_var` we already emit, arm A/B/C/D every cell).
                //
                // LAST in the chain on purpose: § 115's builtin class, § 105's
                // out-of-body class TYPE PARAMETER, § 155's statement-scope
                // typedef and § 11's claim-losing `Owner::td` each own their
                // cells in EVERY view, home included, and this law owns only
                // what is left over inside a CLONE.  The instance is the one
                // every other typespec of a cloned body takes — the HOME
                // package, re-pointed at its ELABORATED view by
                // `importCopyTsFixups` once both views exist, the same
                // hand-off § 36 gives the FORMAL half.
                //
                // § clsScopedTdLocalCloneIsClassMethodOnly198v (VERIFIER FIX).
                // `importCopyTsInst` alone is THREE clone drivers, not one:
                // ParamEmit.cpp:20962 and :21044 clone an imported package
                // FREE SUBROUTINE, and only :23646 clones an out-of-body CLASS
                // METHOD — which is the construct this law was decoded on
                // ("a class method DEFINED OUT OF BODY is a package-scope
                // item").  `pkgClassTfClone` is set by that third driver and
                // by nothing the free-subroutine halves do, so
                // `importCopyTsInst && pkgClassTfClone` is exactly the
                // imported class-method clone (ParamEmit.cpp:23244's own-class
                // pass sets `pkgClassTfClone` with `importCopyTsInst` NULL, so
                // the conjunction excludes it too).
                //
                // MEASURED, one real Surelog golden, arm `v198_5_imports`
                // (`AditV5::clsStV5 scopedV5;` written in the package FREE
                // function `freeV5`, cloned by `import quarryV5::freeV5` and
                // by two wildcard importers): in the ELABORATED view golden
                // keeps the copies that land under a `class_defn` or a
                // `module_inst` RESOLVED (`struct_typespec clsStV5`, no
                // instance) and degrades only the ones directly under the
                // importing PACKAGE — and OUR free-subroutine clone hands the
                // same typespec to both, so firing here wrote
                // `unsupported_typespec` into NINE cells that the pristine
                // binary had RIGHT (AWAY-GOLDEN 9).  The class-method clone
                // has no such coupling: its package-listing copy and its
                // class/module copies are separate objects from separate
                // drivers, and the same arm scores that half TO-GOLDEN with
                // AWAY-GOLDEN 0 (`clsStV5 tfClsV5` / `blkClsV5`).  The free
                // subroutine's own degradation is left as this pass's residue,
                // not guessed at.
                else if (std::string nm198 =
                             (importCopyTsInst && pkgClassTfClone)
                                 ? clsScopedTdLocalName198(fmv)
                                 : std::string{};
                         !nm198.empty()) {
                    auto* uts198 = s.MakeUnsupported_typespec();
                    uts198->VpiName(nm198);
                    if (auto* lsyn198 = fmv.getDeclaredType()->getTypeSyntax())
                        setLoc(uts198, lsyn198->sourceRange());
                    uts198->Instance(importCopyTsInst);
                    if (importCopyTsCollect)
                        importCopyTsCollect->push_back(uts198);
                    vrt->Actual_typespec(uts198);
                }
                // § pkgClassTdImportCopyLocalUnsupported202, SITE 1 of 2 — the
                // SUBROUTINE-BODY local.  src/EmitHelpers.h carries the law,
                // its Surelog decode and the arm A cell behind every clause.
                // The SAME gate as § 198's arm above (`importCopyTsInst &&
                // pkgClassTfClone` = the imported out-of-body CLASS METHOD
                // clone, § clsScopedTdLocalCloneIsClassMethodOnly198v), the
                // same instance (the HOME package, re-pointed at its
                // ELABORATED view by `importCopyTsFixups`), and the same
                // narrow write: only the KIND, the NAME and the INSTANCE move.
                // It sits AFTER § 198 and the two predicates are DISJOINT by
                // construction — § 198 requires the typedef's parent scope to
                // be a ClassType/GenericClassDef, this one requires a Package.
                else if (std::string nm202 =
                             (importCopyTsInst && pkgClassTfClone)
                                 ? pkgClassTdLocalName202(fmv)
                                 : std::string{};
                         !nm202.empty()) {
                    auto* uts202 = s.MakeUnsupported_typespec();
                    uts202->VpiName(nm202);
                    if (auto* lsyn202 = fmv.getDeclaredType()->getTypeSyntax())
                        setLoc(uts202, lsyn202->sourceRange());
                    uts202->Instance(importCopyTsInst);
                    if (importCopyTsCollect)
                        importCopyTsCollect->push_back(uts202);
                    vrt->Actual_typespec(uts202);
                }
                else {
                    vrt->Actual_typespec(vts);
                    deferForeignTopTs(fmv, vrt, vts);
                    if (anonEnumPats653().count(vts) && !vts->VpiParent())
                        anonEnumLocals653.push_back({vts, v});
                }
                const WrittenLife139 wlife139 = writtenLife139(fmv);
                if (!blockLocal && !blockItems9) {
                    // § tfItemLocalAutomaticIsNotWrittenStatic139 — the
                    // TF-ITEM production, Surelog CompileStmt.cpp:1690
                    // `var->VpiAutomatic(!is_static)`.  An INITIALISER is not
                    // part of that rule (it used to gate this arm, so every
                    // initialised tf-item local read 0 against golden's 1 —
                    // MiniAmiq's `uvm_cmdline_processor clp = ...` at
                    // uvm_component.svh:3383), and neither is a written
                    // `static`, which used to be ignored here (the head:
                    // `static string values[$]` at :3380 read 1 against
                    // golden's absent flag).
                    if (wlife139 != WrittenLife139::Static)
                        v->VpiAutomatic(true);
                }
                // § r10fsv3.  A BLOCK-ITEM body local written with the
                // `automatic` KEYWORD carries vpiAutomatic even in the form
                // that otherwise drops it — the flag follows the written
                // lifetime, not the position (golden FuncStructVal:
                // is_inside_cacheable_regions' `automatic logic [..] pass` has
                // it, its two initializer-less siblings at 437/447 do not).
                else if (wlife139 == WrittenLife139::Automatic)
                    v->VpiAutomatic(true);
                if (blockLocal)
                    fnBlockLocalPav.push_back(v);
                funcMap[&fmv] = v;
                fvars->push_back(v);
            }
            // § subroutineLifetimeLocal494, SITE 2 of 2 — the SUBROUTINE-BODY
            // local of the BLOCK-ITEM production (`blockItems9`: Surelog's
            // compileDataDeclaration with pstmt = the task_func itself; the
            // TF-ITEM production is pass 139's tfItemLocalAutomaticIsNotWrittenStatic139
            // and already automatic).  With no lifetime written the local takes
            // the subroutine's own flag (law and citations at
            // lifetimeChainAutomatic494, EmitHelpers.h), written on the
            // compileVariable result: the variable, a ref_var, or the ELEMENT
            // of an array_var — never the array_var (grid fa10 `arr`, fa17
            // `q`/`dyn`, fb07 `q`).  Every factory above has run, so this one
            // pass covers all of them.
            //
            // § subroutineLifetimeLocal494 (v11u494 VERIFIER FIX, switch
            // R11V494_WRITTENAUTOARR_OFF; case tests/probe/v11u494repro/cases/
            // VB/vb04_static_arrays) — a WRITTEN `automatic` reaches the same
            // compileVariable result (CompileStmt.cpp:1152-1155 sets
            // automatic_status, :1212 writes it), so an ARRAY body local written
            // `automatic` carries the flag on its ELEMENT in ANY subroutine:
            // `function static g(); automatic int aa[2];` golden reads 1 on
            // the int_var and 0 on the array_var; § r10fsv3 below the
            // factories marks only the scalar fallback, so the element read 0
            // (pristine and law binary alike).  Scalars are left to § r10fsv3.
            const bool chain494 = blockItems9 && lifetimeChainAutomatic494(tf) &&
                                  lawOn(494, "R11U494_SUBLIFE_OFF");
            const bool wauto494v =
                blockItems9 && lawFixOn(494, "R11V494_WRITTENAUTOARR_OFF");
            if (chain494 || wauto494v) {
                for (auto& fmv : sub.members()) {
                    if (fmv.kind != SymbolKind::Variable || &fmv == sub.returnValVar ||
                        fmv.name == "this")
                        continue;
                    auto it494 = funcMap.find(&fmv);
                    if (it494 == funcMap.end() || !it494->second ||
                        std::find(fvars->begin(), fvars->end(), it494->second) ==
                            fvars->end())
                        continue;
                    const WrittenLife139 wl494 = writtenLife139(fmv);
                    UHDM::any* o494 = it494->second;
                    if (wl494 == WrittenLife139::Automatic) {
                        if (!wauto494v || o494->UhdmType() != UHDM::uhdmarray_var)
                            continue;
                        lawTrace(494, "subroutineLifetimeLocal494",
                                 "written-automatic array " + std::string(fmv.name));
                    }
                    else if (wl494 != WrittenLife139::None || !chain494)
                        continue;
                    // § tdArrLocalBareVar529: the bare array_var IS the
                    // compileVariable result, so it takes the flag
                    // (golden TA/t01 `perm_t p;` vpiAutomatic:1).
                    if (tdArrBareLocals529().count(o494))
                        static_cast<UHDM::array_var*>(o494)->VpiAutomatic(true);
                    else if (o494->UhdmType() == UHDM::uhdmarray_var) {
                        if (auto* el494 = static_cast<UHDM::array_var*>(o494)->Variables())
                            for (auto* e494 : *el494)
                                e494->VpiAutomatic(true);
                    }
                    else if (auto* v494 = any_cast<UHDM::variables*>(o494))
                        v494->VpiAutomatic(true);
                    lawTrace(494, "subroutineLifetimeLocal494",
                             "body " + std::string(fmv.name));
                }
            }
            // § tfItemLocalDeclaredAsData502 — the flags of a TF-ITEM array
            // local (law above, CompileStmt.cpp:1826 and :1140-1157): the
            // array_var automatic unless written `static`, its element only
            // when written `automatic`.
            if (tfDecl502) {
                for (auto& fmv : sub.members()) {
                    if (fmv.kind != SymbolKind::Variable || &fmv == sub.returnValVar ||
                        fmv.name == "this")
                        continue;
                    auto it502 = funcMap.find(&fmv);
                    if (it502 == funcMap.end() || !it502->second ||
                        it502->second->UhdmType() != UHDM::uhdmarray_var ||
                        std::find(fvars->begin(), fvars->end(), it502->second) ==
                            fvars->end())
                        continue;
                    const WrittenLife139 wl502 = writtenLife139(fmv);
                    auto* av502 = static_cast<UHDM::array_var*>(it502->second);
                    av502->VpiAutomatic(wl502 != WrittenLife139::Static);
                    if (auto* el502 = av502->Variables())
                        for (auto* e502 : *el502)
                            e502->VpiAutomatic(wl502 == WrittenLife139::Automatic);
                    lawTrace(502, "tfItemLocalDeclaredAsData502",
                             "array " + std::string(fmv.name));
                }
            }
            fvarsAll71 = fvars;
            // § ctorBodyLocalsNotOnFunc71 — A CLASS CONSTRUCTOR carries NO
            // vpiVariables vector.  Its body locals are listed on the BODY
            // SCOPE alone, which already lists them identically (measured:
            // SimpleUVM's `uvm_objection::new` begin block is byte-identical
            // to golden's, all four entries), so nothing is orphaned; and
            // where a constructor has no body scope at all, golden keeps only
            // the ref_obj USE and no variable object (arm a1 `c_auto::new`).
            // EVERY OTHER SUBROUTINE IS UNTOUCHED — golden puts variables on
            // 665 of SimpleUVM's non-constructor subroutines and we already
            // matched all 665 before this pass.
            //
            // CONSTRUCTOR-NESS IS SLANG'S OWN FLAG, NOT THE NAME.  A NAME test
            // (`sub.name == "new"`) OVER-FIRES: an ESCAPED IDENTIFIER is exempt
            // from keyword rules, so `function int \new (int a);` is an
            // ORDINARY class method that slang also names "new", and golden
            // KEEPS its body local on the function (verifier arm a4_escnew:
            // golden 1, base 1, name-gate 0 — a regression the corpora cannot
            // see because no corpus source uses `\new`).  `MethodFlags::
            // Constructor` is set on the in-body constructor AND on the
            // out-of-body DEFINITION, so all THREE prints of arm a1's
            // `c_oob::new` are covered — including the package-parented one,
            // which was that arm's own cmp head.
            bool ctorNoVars71 =
                (sub.flags & MethodFlags::Constructor) != MethodFlags::None;
            // § qualLifetimeStubListsNoBodyLocals141 — the LAST vector the
            // pass-46 stub was still carrying.  When a class method is written
            // with a QUALIFIER *and* a written LIFETIME,
            // `CompileClass::compile_class_method_` hands `compileFunction`
            // the unadvanced qualifier node, so `Child()` of it is the
            // LIFETIME node instead of the `Function_body_declaration`
            // (CompileStmt.cpp:1844's unwrap `if` never fires) and EVERY node
            // derived from there is invalid: the name, the `Tf_port_list`,
            // and the `Statement_or_null` the body's declarations are
            // compiled from.  § qualifiedLifetimeMethodLosesNamePortsBody46
            // already drops the name (:3104), the io_decls (:4938) and the
            // body (:6125/:6240) for exactly this predicate; the BODY LOCALS
            // are the same casualty and were the only thing left.
            //
            // MEASURED on arm A (g141_a_vars.sv), eleven single-method classes
            // in both views: golden's stub prints vpiParent, vpiFullName,
            // vpiMethod, vpiVisibility, [vpiVirtual] and — for a FUNCTION —
            // vpiReturn, and NOTHING else, whether the locals are
            // initialised (ca1/ca3/ca4/ca5), bare (ca8), inside a named begin
            // block (ca7) or absent (ca2), and whether the subroutine is a
            // function or a TASK (ca6).  The three controls that write only
            // ONE of the two features (cb1 lifetime-only, cb2 qualifier-only,
            // cb3 neither) keep their locals on BOTH sides and are untouched.
            //
            // Corpus reach is the SAME single object pass 46 named:
            // `uvm_pkg.sv:75228 local function automatic int unsigned ceil`
            // in `uvm_reg_map`, whose `int r`/`int r0` are BuildUVMPkg's whole
            // remaining head (`scope::Compare` reaches Variables at
            // generated/src/scope.cpp:340, well before Return/Io_decls/Stmt,
            // and golden's vector is null — hence `LHS: <null>` with the
            // FUNCTION as RHS, the vector overload's lhs-null branch).
            if (!fvars->empty() && !ctorNoVars71 && !qualLifetime46)
                tf->Variables(fvars);
        }

        // Register before the body so recursive calls bind this function.
        // A wildcard-import CLONE takes the registration over for the rest of
        // the importing package's emission: every call written THERE binds the
        // importer's own copy (probe r10evfn 2 — p2::g's body calls p2::f, not
        // p1::f). emitPackage restores the home entry when the view finishes.
        if (sharedScope || reusedShell || !subMap.count(&sub) ||
            pkgImportCloneEmit)
            subMap[&sub] = si;
        // The package's ELABORATED pass builds the twin whose typespecs are
        // folded; remember it so importing modules can list and bind it.
        // A wildcard-import CLONE is not that twin — the home package's own
        // object is, and the clone must not displace it.
        if (pkgScope && !classScope && pkgTopEmit && !pkgImportCloneEmit)
            pkgElabSubTf[&sub] = tf;
        // An ELAB instance's call site sees its OWN per-instance
        // SubroutineSymbol, but the elab view lists (and Surelog binds) the
        // DEF function object: remember the def-emitted subroutine keyed by
        // (definition, name) so such call sites can reach it.
        if (body.asSymbol().kind == SymbolKind::InstanceBody)
            defSubByName.emplace(
                std::make_pair((const Symbol*)&body.asSymbol()
                                   .as<InstanceBodySymbol>()
                                   .getDefinition(),
                               std::string(sub.name)),
                (const Symbol*)&sub);

        // A `$bits(<formal>)` inside a LOCAL's type binds that formal's
        // io_decl (Surelog). The deferred module-net drain never reaches it —
        // it walks up to an InstanceBody and binds DEF nets, while a
        // subroutine's formals are io_decls (PackFunc's
        // `reg [$bits(a)-1:0] a_vec`). Both exist by now, so bind by name
        // against this function's own io_decls.
        if (!ios->empty() && fvarsAll71 && !fvarsAll71->empty())
            for (auto* fv0 : *fvarsAll71) {
                auto* frt0 = fv0->Typespec();
                auto* fts0 = frt0 ? frt0->Actual_typespec() : nullptr;
                if (!fts0 || fts0->UhdmType() != UHDM::uhdmlogic_typespec)
                    continue;
                auto* rgs0 = ((UHDM::logic_typespec*)fts0)->Ranges();
                if (!rgs0)
                    continue;
                std::function<void(UHDM::any*)> bindIo = [&](UHDM::any* n0) {
                    if (!n0)
                        return;
                    if (n0->UhdmType() == UHDM::uhdmref_obj) {
                        auto* r2 = (UHDM::ref_obj*)n0;
                        if (r2->Actual_group())
                            return;
                        // § bodyFormalLocalTypeUnbound672 (r11u672,
                        // R11U672_BODYFORMALBITS_OFF) — the formal a local's
                        // type reads must be declared in the HEADER
                        // (`function f(input logic [3:0] a)`) for the
                        // definition view to bind it: one declared in the
                        // BODY (`input logic [3:0] a;` after the header)
                        // leaves golden v1.96's ref_obj unbound in a
                        // package subroutine without -elabuhdm (pair
                        // tests/probe/r11u672repro/cases/pf f07 body / f14
                        // header; f11 a task; f12 another bound form; f21 a
                        // class method; f26 a `$unit` function), while the
                        // -elabuhdm view binds it (f07, mode pair).  A
                        // module subroutine is not this law's (golden binds
                        // an implicit module net there in both views,
                        // residue f09).
                        const Scope* ps672 = sub.getParentScope();
                        const bool home672 =
                            ps672 && (ps672->asSymbol().kind == SymbolKind::Package ||
                                      ps672->asSymbol().kind == SymbolKind::ClassType ||
                                      ps672->asSymbol().kind == SymbolKind::CompilationUnit);
                        if (home672 && !elabUhdmView121 &&
                            lawOn(672, "R11U672_BODYFORMALBITS_OFF")) {
                            bool body672 = false;
                            for (auto* fa672 : sub.getArguments())
                                if (fa672->name == r2->VpiName()) {
                                    // The declarator's owner: a PortDeclaration
                                    // in the body, a FunctionPort in the header.
                                    for (auto* sy672 = fa672->getSyntax(); sy672;
                                         sy672 = sy672->parent) {
                                        if (sy672->kind == syntax::SyntaxKind::FunctionPort)
                                            break;
                                        if (sy672->kind ==
                                            syntax::SyntaxKind::PortDeclaration) {
                                            body672 = true;
                                            break;
                                        }
                                    }
                                    break;
                                }
                            // § importedPkgTwinKeepsBinding672v (v11u672,
                            // R11V672_IMPORTEDTWIN_OFF) — the DEFINITION-view
                            // object of a PACKAGE subroutine (the first of the
                            // two package views, pkgTopEmit false) is not this
                            // law's when a module, an interface or the
                            // compilation unit imports the package: golden
                            // binds that object's ref to an implicit net of
                            // the importer named for the formal (work@top.a),
                            // as for a module's own subroutine (f09); the
                            // top-view object stays unbound.  Pairs tools/probe/v11u672repro/cases/F
                            // v28 (a scoped reference `aa::K`, no import) /
                            // v26 (`import aa::K;`), v25 (module) / v27
                            // (program).  The abstention leaves the base's
                            // io_decl in that twin (residue: the importer's
                            // implicit net is not modelled).
                            if (body672 && !pkgTopEmit && ps672 &&
                                ps672->asSymbol().kind == SymbolKind::Package &&
                                fixOn(672, "R11V672_IMPORTEDTWIN_OFF") &&
                                pkgImportedByInstance672v(comp,
                                                          ps672->asSymbol().name)) {
                                lawTrace(672, "§ importedPkgTwinKeepsBinding672v",
                                         std::string(r2->VpiName()));
                                body672 = false;
                            }
                            if (body672) {
                                lawTrace(672, "§ bodyFormalLocalTypeUnbound672",
                                         std::string(r2->VpiName()));
                                return;
                            }
                        }
                        for (auto* io0 : *ios)
                            if (io0->VpiName() == r2->VpiName()) {
                                r2->Actual_group(io0);
                                break;
                            }
                    }
                    else if (n0->UhdmType() == UHDM::uhdmoperation) {
                        if (auto* ops2 = ((UHDM::operation*)n0)->Operands())
                            for (auto* o2 : *ops2)
                                bindIo(o2);
                    }
                    else if (n0->UhdmType() == UHDM::uhdmsys_func_call) {
                        if (auto* ar2 =
                                ((UHDM::sys_func_call*)n0)->Tf_call_args())
                            for (auto* o2 : *ar2)
                                bindIo(o2);
                    }
                };
                for (auto* rg0 : *rgs0) {
                    bindIo(rg0->Left_expr());
                    bindIo(rg0->Right_expr());
                }
            }

        // Body: refs to the return value bind a local var that Surelog only
        // creates in the write phase; record them for late patching.
        // § retVarTdViewFold19 — the fold state of a BARE package-typedef
        // return is view-dependent (§ pkgTdRangeViewFold18) and the drain runs
        // after every view is emitted, so decide it HERE while
        // curPkgEmitSym/pkgEmitTopView/pkgClassTfClone still describe the body
        // being walked.
        bool tdOwnDef19 = true;
        if (auto* rta19 = pkgHomedTdAlias18(sub.getReturnType()))
            tdOwnDef19 = pkgTdOwnDefView(*rta19);
        pendingFuncRet.push_back(
            {&sub, fullName, {}, pkgScope ? (UHDM::instance*)m : nullptr,
             pkgImportCloneEmit ? pkgImportCloneRetVar : nullptr,
             pkgImportCloneEmit ? pkgImportCloneHomePkg : nullptr, tdOwnDef19,
             tf, classScope, pkgImportCloneEmit, tsInst});
        size_t pfIdx = pendingFuncRet.size() - 1;
        auto* savedSym = funcRetSym;
        auto* savedRefs = funcRetRefs;
        funcRetSym = sub.returnValVar;
        funcRetRefs = &pendingFuncRet[pfIdx].refs;
        // § retNameSelBindsHomeReturnInCloneOnly171 — the collector is armed
        // for a WILDCARD-IMPORT CLONE body and for nothing else.  The gate is
        // the pointer itself, so every home-package and class body walks with
        // it null and cannot push a single object: that is what makes the
        // four mint sites incapable of moving a cell outside the clone views.
        // Its lifetime is exactly `funcRetRefs`' — same entry, same save and
        // restore around the body walk.
        auto* savedSelRefs171 = funcRetSelRefs171;
        funcRetSelRefs171 =
            pkgImportCloneEmit ? &pendingFuncRet[pfIdx].selRefs171 : nullptr;
        auto* savedTf = currentTf;
        currentTf = tf;
        auto* savedSubSym = currentSubSym;
        currentSubSym = &sub;
        // The BODY is compiled with the subroutine's own scope on the lookup
        // path, so a reference there resolves the parameter normally — the
        // declaration-type rule ends here (arm a2/n5: the same `p5` binds the
        // net in the reg range and the PARAMETER one line down).
        fnDeclTsSub = nullptr;
        bool selOwner = beginSelTrack();
        bool savedCMNB = classMethodNoBind;
        // ...but only for a method written INSIDE the class. An OUT-OF-BODY
        // definition is compiled in the home PACKAGE's scope, where Surelog
        // has a full symbol table: its refs bind their io_decl / body local /
        // enum const everywhere, exactly like a package function's. Measured
        // on a purpose-built golden holding both spellings of one method
        // (r10apb2 repro 5) — the in-class twin's identical body binds
        // nothing outside the if condition.
        classMethodNoBind = classScope && !oob;
        // LAW C's stable half (see UhdmExporter.h): unlike classMethodNoBind
        // these are NOT toggled inside conditions — a call's binding does not
        // depend on where in the body it sits.
        bool savedSCS9 = curSubClassScope9;
        bool savedSOB9 = curSubOob9;
        curSubClassScope9 = classScope;
        curSubOob9 = oob;
        // A `$unit`-scope subroutine's body binds NOTHING — not its formals'
        // io_decls, not its block locals, not its for-loop iterators.  The
        // compilation unit is compiled before any instance exists and
        // Surelog never revisits it with a symbol table, the same shape
        // classMethodNoBind describes for an in-class method.  Scr1SvTests
        // measures it exactly: of the 73 references inside the design-level
        // `scr1_lead_zeros_cnt_2` / `scr1_lead_zeros_cnt_32` bodies (from
        // `scr1_search_ms1.svh`, included at $unit scope), golden binds ZERO
        // and we bound 35 — while the byte-identical `scr1_search_one_2`
        // body compiled inside module scr1_ipic binds its `din` io_decl.
        bool savedUSNB9 = unitSubNoBind9;
        if (auto* usc9 = sub.getParentScope())
            unitSubNoBind9 =
                usc9->asSymbol().kind == SymbolKind::CompilationUnit;
        bool savedPDV9 = pkgDefViewBody9;
        // The un-elaborated package view: its own functions during the def
        // pass, and the class-method clones emitPackageClassMethodClones
        // appends to it (see pkgDefViewBody9).
        pkgDefViewBody9 =
            cloneMode || (pkgScope && !classScope && !pkgTopEmit);
        // § negLitPkgRetFold86 — the ELABORATED-package compile's own window
        // (see UhdmExporter.h).  The HOME test is a PACKAGE-scope subroutine:
        // the package's own function/task, or an out-of-body class-method
        // DEFINITION whose class is declared in a package.  The VIEW test
        // excludes only the home package's DEF twin — an IMPORT CLONE keeps
        // the fold in both of the importer's views, because golden's clone is
        // a copy of the elaborated object (arm a4).
        bool savedPRF86 = pkgRetFoldHome86;
        bool savedPKH17 = curSubPkgHome17;
        {
            bool homePkg86 = pkgScope && !classScope;
            if (!homePkg86 && classScope && oob)
                if (auto* hp86 = ((UHDM::class_defn*)m)->VpiParent())
                    homePkg86 = hp86->UhdmType() == UHDM::uhdmpackage;
            pkgRetFoldHome86 =
                homePkg86 && !(pkgDefViewBody9 && !pkgImportCloneEmit);
            // § foreachElabLoopVarAnyKindBinds17's home half (see
            // UhdmExporter.h) — the SAME home test, without the view clause:
            // the def twin lists an unresolved `ref_var` loop variable and so
            // registers nothing anyway.
            curSubPkgHome17 = homePkg86;
        }
        auto* savedBodyStmt9 = tfBodyStmt9;
        bool savedBodyIo9 = tfBodyTfItems9;
        auto savedBodyPa9 = std::move(tfBodyPa9);
        auto savedBodyPaAnch9 = std::move(tfBodyPaAnchor9);
        tfBodyStmt9 = (const void*)&body557(sub);
        tfBodyTfItems9 = !blockItems9;
        tfBodyPa9 = taskBodyPa9;
        tfBodyPaAnchor9 = taskBodyPaAnchor9;
        bool savedPaUsed9 = tfBodyPaUsed9;
        tfBodyPaUsed9 = false;
        // § stmtScopeTdListedOnEnclosingScope157 — the SITE 2 / SITE 3
        // handshake (see UhdmExporter.h).  Saved and restored with the other
        // per-body flags so a NESTED subroutine emission cannot answer for its
        // caller.
        bool savedTdListed157 = tfBodyTdListed157;
        tfBodyTdListed157 = false;
        // § constructorBodyElementShift27 — a CLASS CONSTRUCTOR's body is
        // compiled by compileClassConstructorDeclaration, not by
        // compileFunction, and the two laws that separates out live in
        // StmtEmit's statement-list arm.  `NoPorts` is the load-bearing half:
        // with no tf_port_list the routine's `fC->Child(nodeId)` is the first
        // BODY element, and the statement walk starts one element late.
        bool savedCtor27 = tfBodyCtor27;
        bool savedCtorNP27 = tfBodyCtorNoPorts27;
        tfBodyCtor27 =
            (sub.flags & MethodFlags::Constructor) != MethodFlags::None;
        tfBodyCtorNoPorts27 = tfBodyCtor27 && sub.getArguments().empty();
        // § stmtScopeTdListedOnEnclosingScope157 — SITE 3 runs AFTER both
        // `tfBodyTfItems9` and `tfBodyCtor27` have been restored to the
        // ENCLOSING subroutine's values, so its two gates are captured here,
        // while they still describe THIS body.
        const bool tdTfItems157 = tfBodyTfItems9;
        const bool tdCtor157 = tfBodyCtor27;
        // § qualifiedCtorLosesPortListAndBody27: the routine never reaches a
        // statement at all when a qualifier displaced its anchor.
        // § qualifiedLifetimeMethodLosesNamePortsBody46: same, one node further
        // along (a written lifetime behind a class-item qualifier).
        // § unitOobBodyBindsAsUnitSub670 — the window of the design
        // listing's body (ExprEmit.cpp records, the § 432 walk spares).
        const bool savedUOB670 = unitOobBody670();
        unitOobBody670() = unitOobFn402;
        auto* body = (qualCtor27 || qualLifetime46)
                         ? nullptr
                         : emitStmt(body557(sub), tf, fullName, funcMap);
        unitOobBody670() = savedUOB670;
        // § unitOobBodyRefChainName432 (r11u432, R11U432_UNITOOBREF_OFF;
        // cases tests/probe/r11u432repro/cases/TN; sv-tests hdlconvertor
        // p193_2's fullname cells) — in the body of a $unit class's
        // out-of-body FUNCTION listed on the design (§ unitOobFuncOnDesign402,
        // named `C::f` with no package or class on its parent chain) golden
        // stores no full name on the body's objects: the reader synthesises
        // `C::f.q` from the parent chain, joined by `.` since no package or
        // class lies on it (golden TN/tn01 `C::f.p`, `C::f.C::p`).  Ours
        // joined the scope `C::f` with `::` (joinRef's scoped-root rule,
        // `C::f::q`).  The body's references named under `C::f::` keep no
        // full name; its declared objects (a named block, a block's
        // variable and its typespec reference) read the same chain spelled
        // out, `C::f.blk.y` (golden TN/tn09); a package-homed definition (`pk::C::f::q`, golden the same
        // synthesis through the package) is not on this path.  The
        // references (ref_obj) are the objects that carry such a name.
        // § unitOobBodyArgRefUnbound432 (r11u432, R11U432_UNITOOBARG_OFF;
        // cases tests/probe/r11u432repro/cases/TP tp02, TN tn09) — in the
        // same body a reference to one of the function's own arguments or
        // locals carries no actual in golden (TP/tp02 `return a;` ref_obj a
        // with no vpiActual, ours bound to the io_decl `a`; TN/tn02 a local
        // `int x`): the design listing's body is compiled in `$unit`, where
        // the definition's own declarations are not bound.
        const bool oobRef432 = lawOn(432, "R11U432_UNITOOBREF_OFF");
        const bool oobArg432 = lawOn(432, "R11U432_UNITOOBARG_OFF");
        if (unitOobFn402 && body && (oobRef432 || oobArg432)) {
            struct OobRefs432 final : public UHDM::UhdmListener {
                const UHDM::any* root = nullptr;
                std::string pfx;
                std::string full;
                int n = 0;
                const UHDM::any* tf = nullptr;
                bool names = true, args = true;
                int na = 0;
                bool inside(const UHDM::any* o, const UHDM::any* r) const {
                    for (int k = 0; o && k < 512; ++k, o = o->VpiParent())
                        if (o == r)
                            return true;
                    return false;
                }
                // `C::f::blk::y` -> `C::f.blk.y`: the chain below the
                // function joined by `.` (a declared name has no `::`)
                std::string dotted(std::string_view f) const {
                    std::string rest(f.substr(pfx.size()));
                    std::string out = full + ".";
                    for (size_t i = 0; i < rest.size(); ++i) {
                        if (rest.compare(i, 2, "::") == 0) {
                            out += '.';
                            ++i;
                        }
                        else
                            out += rest[i];
                    }
                    return out;
                }
                bool under(std::string_view f) const {
                    return f.size() > pfx.size() && f.compare(0, pfx.size(), pfx) == 0;
                }
                void enterAny(const UHDM::any* const o) override {
                    if (!inside(o, root)) {
                        visited.insert(o);
                        return;
                    }
                    // a call of another `$unit` class's out-of-body function
                    // listed on the design keeps no vpiFunction (golden
                    // TN/tn10 `g()` unbound)
                    if (args && o->UhdmType() == UHDM::uhdmfunc_call)
                        if (auto* fn = ((const UHDM::func_call*)o)->Function();
                            fn && fn->VpiParent() &&
                            fn->VpiParent()->UhdmType() == UHDM::uhdmdesign &&
                            fn->VpiName().find("::") != std::string_view::npos) {
                            const_cast<UHDM::func_call*>((const UHDM::func_call*)o)
                                ->Function(nullptr);
                            ++na;
                        }
                    if (!names || o->UhdmType() == UHDM::uhdmref_obj)
                        return;
                    // a select (bit_select is-a ref_obj) reads its chain too
                    if (auto* rs = any_cast<const UHDM::ref_obj*>(o)) {
                        if (under(rs->VpiFullName())) {
                            const_cast<UHDM::ref_obj*>(rs)->VpiFullName(std::string_view());
                            ++n;
                        }
                        return;
                    }
                    if (auto* v = any_cast<const UHDM::variables*>(o); v && under(v->VpiFullName())) {
                        const_cast<UHDM::variables*>(v)->VpiFullName(dotted(v->VpiFullName()));
                        ++n;
                    }
                    else if (auto* sc = any_cast<const UHDM::scope*>(o); sc && under(sc->VpiFullName())) {
                        const_cast<UHDM::scope*>(sc)->VpiFullName(dotted(sc->VpiFullName()));
                        ++n;
                    }
                    else if (auto* rt = any_cast<const UHDM::ref_typespec*>(o); rt && under(rt->VpiFullName())) {
                        const_cast<UHDM::ref_typespec*>(rt)->VpiFullName(dotted(rt->VpiFullName()));
                        ++n;
                    }
                }
                void enterRef_obj(const UHDM::ref_obj* const o) override {
                    if (!inside(o, root))
                        return;
                    if (names && under(o->VpiFullName())) {
                        const_cast<UHDM::ref_obj*>(o)->VpiFullName(std::string_view());
                        ++n;
                    }
                    // § unitOobBodyArgRefUnbound432 — a reference to one of
                    // the function's own arguments or locals keeps no actual.
                    // § unitOobBodyBindsAsUnitSub670 — except a reference
                    // the eager walk binds (recorded at the bind gate).
                    if (args && o->Actual_group() && inside(o->Actual_group(), tf) &&
                        !unitOobEagerRefs670().count(o)) {
                        const_cast<UHDM::ref_obj*>(o)->Actual_group(nullptr);
                        ++na;
                    }
                }
            } w432;
            w432.root = body;
            w432.pfx = fullName + "::";
            w432.full = fullName;
            w432.tf = tf;
            w432.names = oobRef432;
            w432.args = oobArg432;
            w432.listenAny(body);
            if (oobRef432)
                lawTrace(432, "unitOobBodyRefChainName432",
                         fullName + " " + std::to_string(w432.n));
            if (oobArg432)
                lawTrace(432, "unitOobBodyArgRefUnbound432",
                         fullName + " " + std::to_string(w432.na));
        }
        // A constructor body that is one bare `super.new(...)` never reaches
        // the statement-list arm.  Golden emits NOTHING for it: with no
        // tf_port_list the super.new IS the mistaken port list, so the
        // statement walk starts past it and counts zero (t37b c_np_s_0,
        // uvm_table_printer::new / every empty uvm_*_phase::new).
        // § ctorLeadStmtKept599 (R11U599_CTORLEAD_OFF) — since Surelog v1.94
        // the walk starts ON a leading super_dot_new (CompileStmt.cpp:2641),
        // so the lone `super.new(...)` is kept, bare under the function
        // (:2665-2678; grid r11u599repro G g01/g02/g15/g20).
        if (tfBodyCtorNoPorts27 && body &&
            body557(sub).kind != StatementKind::List &&
            isSuperNewStmt27(body557(sub))) {
            if (lawOn(599, "R11U599_CTORLEAD_OFF"))
                lawTrace(599, "§ ctorLeadStmtKept599", fullName + " lone super.new");
            else
                body = nullptr;
        }
        // § thisSuperNewAssignNoStmt3 — CALL SITE 5 of 5: a body slang did NOT
        // wrap in a StatementList reaches emitStmt's ExpressionStatement arm
        // directly, so the three list call sites never see it; golden gives such
        // a subroutine NO vpiStmt (arms a1 m4/m8/m9, a2 n3/n4/n5/n8, a3 p1/p3).
        // THE CONSTRUCTOR IS EXCLUDED and the exclusion is the gate that makes
        // this law match golden rather than exceed it: a3 p2 and a2 `new` are a
        // constructor whose WHOLE body is the assignment and golden KEEPS an
        // (Lhs-less, Rhs-less) assignment there.  `tfBodyCtor27` is still live
        // at this point — it is restored on the next line — so it is the
        // constructor test, matching the `super.new` drop just above.
        if (body && !tfBodyCtor27 &&
            body557(sub).kind != StatementKind::List &&
            thisSuperNewAssignNoStmt3(body557(sub)))
            body = nullptr;
        tfBodyCtor27 = savedCtor27;
        tfBodyCtorNoPorts27 = savedCtorNP27;
        // § pkgCloneHierBind9 — record this body's own locals+formals by NAME
        // when it is a WILDCARD-IMPORT package CLONE.  Surelog re-resolves a
        // clone's dotted references against the importing package's symbol
        // table, so the BASE of every hier_path and the PREFIX of every
        // method_func_call binds there while the home package's identical
        // body leaves them null (census r10uvm9e on SeqDriver: of golden's
        // i0 hier_path element refs, adpcm_pkg -- the `package adpcm_pkg;
        // import uvm_pkg::*;` clone -- has 3544 SET and uvm_pkg 0, and the
        // same split holds for method_func_call prefixes, 1016 vs 0; our
        // clone matched the HOME view everywhere).  The bind targets are
        // subroutine-LOCAL objects only: `this` and class PROPERTIES stay
        // null in golden's clone too (1254 of the 1256 remaining nulls).
        // Applied in the deferred pass so the hier_paths built by all ~15
        // ExprEmit shapes are covered from one place.
        if (pkgImportCloneEmit && tf) {
            // § importCloneBareTdAlias16 — the clone bodies are also the ones
            // whose package-typedef alias chain stays BARE all the way down.
            pkgImportCloneTfs16.insert(tf);
            // § cloneStmtHomeVarRef17 — the home subroutine this clone was
            // re-emitted from (emitTaskFuncs is called with onlySub = the
            // home symbol, so `sub` IS it).
            pkgCloneHomeSub17[tf] = (const Symbol*)&sub;
            std::map<std::string, UHDM::any*> lm9;
            for (auto& [sy9, ob9] : funcMap) {
                if (!sy9 || !ob9 || sy9->name.empty())
                    continue;
                bool local9 = false;
                for (auto* sc9 = sy9->getParentScope(); sc9;
                     sc9 = sc9->asSymbol().getParentScope())
                    if (&sc9->asSymbol() == (const Symbol*)&sub) {
                        local9 = true;
                        break;
                    }
                if (local9)
                    lm9.emplace(std::string(sy9->name), ob9);
            }
            // § cloneBodyIsAScopeEvenWithNoOwnLocals181 — REGISTER THE BODY
            // WHETHER OR NOT `lm9` HAS ANYTHING IN IT.  `lm9` holds only the
            // subroutine's OWN formals and function-scope locals; the two
            // targets that matter most to a clone are found by the CLIMB in
            // `pkgCloneHierBind9`'s `bind9`, not by this map at all — a
            // BLOCK-local (`blockVar9`) and a foreach LOOP VARIABLE
            // (`loopVar37`, § pkgCloneLoopVarBind37, whose object is in no
            // Variables() listing anywhere).  `bind9` reaches that climb only
            // after `pkgCloneBodyLocals9.find(tf9)` succeeds, so an
            // `if (!lm9.empty())` guard silently switched the WHOLE clone-body
            // binding law off for any subroutine that declares nothing at its
            // own level.
            //
            // `uvm_table_printer::calculate_max_widths` (uvm-1.2
            // base/uvm_printer.svh:1013) is exactly that shape — `function
            // void ...();` with no formals, no return variable and every
            // declaration inside the `foreach (m_rows[j])` block — so its
            // clone's `m_rows[j]` index reference stayed BARE where golden
            // binds it to the § cloneLoopVarShared37 object, while
            // `uvm_table_printer::emit` (:1036, which owns `string s;` …)
            // bound its `foreach (m_rows[i])` index normally.  That pair is
            // the whole distinguisher: same package, same class, same
            // statement shape, one line of difference in the DECLARATION
            // count of the enclosing subroutine.
            //
            // Surelog has no such condition: `importPackage` re-resolves a
            // clone body's names against the IMPORTING package's symbol table
            // for every cloned subroutine alike, so an empty own-scope is not
            // a reason to stop being a clone-binding scope.  The map itself
            // is still the last resort in `bind9`, and an empty one simply
            // finds nothing — no cell can move on the map's account.
            pkgCloneBodyLocals9[tf] = std::move(lm9);
        }
        bool paUsed9 = tfBodyPaUsed9;
        bool tdListed157 = tfBodyTdListed157;
        tfBodyTdListed157 = savedTdListed157;
        tfBodyPaUsed9 = savedPaUsed9;
        tfBodyStmt9 = savedBodyStmt9;
        tfBodyTfItems9 = savedBodyIo9;
        tfBodyPa9 = std::move(savedBodyPa9);
        tfBodyPaAnchor9 = std::move(savedBodyPaAnch9);
        // A body that is a SINGLE statement (an explicit `begin..end`, or one
        // bare statement) never reaches the statement-list arm, so the
        // param-carrying wrapper is built here instead — same shape, same
        // second-item anchor (probe r10c4_p1 C/D).
        if (body && !taskBodyPa9.empty() && !paUsed9) {
            auto* ub9 = s.MakeBegin();
            ub9->VpiFullName(fullName);
            ub9->VpiParent(tf);
            std::vector<SourceRange> items9;
            for (auto& pr9 : taskBodyPaAnchor9)
                if (pr9.start())
                    items9.push_back(pr9);
            const Statement& bstmt9 = body557(sub);
            items9.push_back(bstmt9.syntax ? bstmt9.syntax->sourceRange()
                                           : bstmt9.sourceRange);
            std::stable_sort(items9.begin(), items9.end(),
                             [](const SourceRange& a, const SourceRange& b) {
                                 return a.start() < b.start();
                             });
            setLoc(ub9, items9.size() >= 2 ? items9[1] : items9[0]);
            auto* bstmts9 = s.MakeAnyVec();
            for (auto* pa9 : taskBodyPa9) {
                pa9->VpiParent(ub9);
                if (!fnBodyPa536)
                    bstmts9->push_back(pa9);
            }
            body->VpiParent(ub9);
            bstmts9->push_back(body);
            ub9->Stmts(bstmts9);
            body = ub9;
        }
        // § emptyFnBodyEndLabelBegin65 — the empty-bodied labelled subroutine's
        // own `begin`.  Placed here, after every body-DROP rule above, so the
        // gate can never fire on a body those rules emptied: it is a SYNTAX
        // test (`items` empty), and every dropped body has items — EXCEPT the
        // § qualifiedLifetimeMethodLosesNamePortsBody46 family, whose body is
        // nulled at 5213 WITHOUT looking at it (verifier F1, arm v1_qualdrop.sv
        // q01-q06: a syntactically-empty qualified+lifetime method would take
        // this arm while golden collapses the whole method to a stub with
        // -NONE- at vpiStmt — six surplus blocks, 0 corpus sites).  The
        // !qualLifetime46 term makes the stated argument true instead of
        // merely unviolated.  qualCtor27's family is already excluded by the
        // predicate's constructor term.
        if (!body && !qualLifetime46)
            if (auto* ebn65 = emptyFnBodyEndLabel65(sub)) {
                auto* eb65 = s.MakeBegin();
                eb65->VpiParent(tf);
                eb65->VpiFullName(fullName);
                setLoc(eb65, ebn65->name.range());
                body = eb65;
            }
        curSubPkgHome17 = savedPKH17;
        classMethodNoBind = savedCMNB;
        curSubClassScope9 = savedSCS9;
        curSubOob9 = savedSOB9;
        unitSubNoBind9 = savedUSNB9;
        pkgDefViewBody9 = savedPDV9;
        pkgRetFoldHome86 = savedPRF86;
        // § tfDeclOnlyBodyBegin412 (r11u412, R11U412_DECLONLYBODY_OFF; cases
        // tools/probe/r11u412repro/cases/TB; sv-tests hdlconvertor
        // std2012/p90, std2017/p126) — a BLOCK-ITEM body holding
        // declarations and NO statement: Surelog compiles each declaration
        // as a body item, so with two or more of them its synthesised
        // `begin` (the statement-list wrapper the body with statements
        // already gets) is built anyway, located at the SECOND item and
        // holding the locals, which it parents (golden TB tb01 t2/t3, tb02
        // f1); with exactly one declaration of a task or void function there
        // is no wrapper and the subroutine lists its locals TWICE, once from
        // its own scope and once from the body item (tb01 t1, tb02 t7).  A
        // non-void function's single multi-declarator item (tb02 f2, where
        // golden hangs the second local under an assignment) abstains.
        // § cloneDeclOnlyTwinOwnObject458 (r11u458, R11U458_CLONETWIN_OFF;
        // cases tests/probe/r11u458repro/cases/LT) — an IMPORTER's copy of a
        // subroutine whose body is declarations only is Surelog's deep clone
        // (UHDM DeepClone) of the home's compiled subroutine, which clones
        // every entry of the variable list on its own: the second listing of
        // § tfDeclOnlyBodyBegin412 (a task's or void function's lone item)
        // and the repeated first declarator of § fnDeclOnlyFirstTwice412v
        // are DISTINCT objects in the copy (golden `ap::C::t::un` twice, the
        // second with its own ref_typespec and int_typespec, parented at the
        // task), the same object twice in the home.  Ours listed the copy's
        // one object twice, so the second entry walked as already visited
        // (strict `depth`).  Only under the importer copy emission; the
        // entry's position is recorded here and the deep copy is taken
        // design-final (UhdmExporter final287), after every rebind of the
        // first entry's typespecs has run, so the copy clones their final
        // state.
        auto cloneTwin458 = [&](UHDM::variables* v, size_t at) {
            if (pkgImportCloneEmit && v && lawOn(458, "R11U458_CLONETWIN_OFF"))
                g_cloneTwin458.push_back({tf, at});
        };
        if (!body && !qualLifetime46 && blockItems9 && fvarsAll71 &&
            !fvarsAll71->empty() && tf->Variables() == fvarsAll71 &&
            (sub.flags & MethodFlags::Constructor) == MethodFlags::None &&
            lawOn(412, "R11U412_DECLONLYBODY_OFF"))
            if (auto fsyn412 = sub.getSyntax())
                if (auto* fd412 = fsyn412->as_if<syntax::FunctionDeclarationSyntax>()) {
                    std::vector<const syntax::SyntaxNode*> it412;
                    bool decl412 = true;
                    for (auto* i412 : fd412->items) {
                        if (i412->kind == syntax::SyntaxKind::PortDeclaration)
                            continue;
                        if (i412->kind != syntax::SyntaxKind::DataDeclaration)
                            decl412 = false;
                        it412.push_back(i412);
                    }
                    bool voidOrTask412 = sub.subroutineKind == SubroutineKind::Task ||
                                         sub.getReturnType().isVoid();
                    if (decl412 && it412.size() >= 2) {
                        auto* bb412 = s.MakeBegin();
                        bb412->VpiFullName(fullName);
                        bb412->VpiParent(tf);
                        setLoc(bb412, it412[1]->sourceRange());
                        auto* bv412 = s.MakeVariablesVec();
                        for (auto* v412 : *fvarsAll71) {
                            v412->VpiParent(bb412);
                            bv412->push_back(v412);
                        }
                        bb412->Variables(bv412);
                        body = bb412;
                        lawTrace(412, "tfDeclOnlyBodyBegin412", "begin " + fullName);
                    }
                    // § fnDeclOnlyFirstTwice412v (v11u412,
                    // R11V412_FNFIRSTTWICE_OFF; cases
                    // tools/probe/v11u412repro/cases/VD) — a FUNCTION
                    // (void or not) whose one declaration item is its whole
                    // body lists every declarator once and then the FIRST
                    // again, the second and later declarators each parented
                    // at an unlisted blocking assignment at the declarator
                    // (golden VD vd06 `function void f(); int a, b;` lists
                    // a b a, vd10 a b c a, vd09 `function int f(); int a;`
                    // a a, r11u412 TB tb02 f2); only a TASK lists the whole
                    // item twice (vd11 a b c a b c).  The law listed a void
                    // function's item twice and left a non-void one alone.
                    else if (decl412 && it412.size() == 1 &&
                             sub.subroutineKind == SubroutineKind::Function &&
                             fixOn(412, "R11V412_FNFIRSTTWICE_OFF")) {
                        auto* dv412 = s.MakeVariablesVec();
                        bool first412 = true;
                        for (auto* v412 : *fvarsAll71) {
                            dv412->push_back(v412);
                            if (first412) {
                                first412 = false;
                                continue;
                            }
                            auto* as412 = s.MakeAssignment();
                            as412->VpiOpType(vpiAssignmentOp);
                            as412->VpiBlocking(true);
                            as412->VpiParent(tf);
                            copyLoc(as412, v412);
                            as412->Lhs(v412);
                            v412->VpiParent(as412);
                        }
                        cloneTwin458(fvarsAll71->front(), dv412->size());
                        dv412->push_back(fvarsAll71->front());
                        tf->Variables(dv412);
                        lawTrace(412, "fnDeclOnlyFirstTwice412v", fullName);
                    }
                    else if (decl412 && it412.size() == 1 && voidOrTask412) {
                        auto* dv412 = s.MakeVariablesVec();
                        for (auto* v412 : *fvarsAll71)
                            dv412->push_back(v412);
                        for (auto* v412 : *fvarsAll71) {
                            cloneTwin458(v412, dv412->size());
                            dv412->push_back(v412);
                        }
                        tf->Variables(dv412);
                        lawTrace(412, "tfDeclOnlyBodyBegin412", "twice " + fullName);
                    }
                }
        if (body)
            tf->Stmt(body);
        // § anonEnumPackedDimTs653 — the wrapper is parented at the
        // declaring scope (`pats->VpiParent(pstmt)`): the scope the local
        // lands in (golden EP ep09: the function body's begin).
        for (auto& [pt653, pv653] : anonEnumLocals653)
            if (!pt653->VpiParent() && pv653->VpiParent()) {
                UHDM::BaseClass* sc653 = pv653->VpiParent();
                // § anonEnumDimInitParent653v (v11u653,
                // R11V653_INITPARENT_OFF) — an INITIALIZED local's variable
                // is parented at its initializing assignment, the wrapper at
                // the scope that assignment stands in (golden v11u653 E e21
                // function, e29 task, e32 two locals of one declaration:
                // ^begin, where the law wrote ^assignment).
                if (sc653->UhdmType() == UHDM::uhdmassignment && sc653->VpiParent() &&
                    fixOn(653, "R11V653_INITPARENT_OFF"))
                    sc653 = sc653->VpiParent();
                pt653->VpiParent(sc653);
            }
        // § stmtScopeTdListedOnEnclosingScope157, SITE 3 of 3 — the SUBROUTINE
        // WITH NO SYNTHESISED WRAPPER.  Surelog's "Page 983, 2017 Standard:
        // 0 or 1 Stmt" arm passes the `task`/`function` ITSELF as `pstmt`
        // (`CompileStmt.cpp:2115-2121` / `:2560-2566`), so a body whose only
        // item is the typedef lists on the task_func.  Reached only when SITE 2
        // did not fire — a wrapper that exists owns the listing, and an
        // explicit `begin` body owns its own typedefs through SITE 1 (they are
        // members of the BLOCK symbol, not of the subroutine, so this call
        // finds nothing there).  grid157 `e_edge` `soleTd*` score it.
        // ...and ONLY when Surelog's own item count is exactly ONE, which is
        // the whole condition for its "0 or 1 Stmt" arm
        // (`subroutineBodyItemCount157`, src/EmitHelpers.h, carries the count
        // rule and the five measured golden answers).  A body of a typedef
        // AND anything else — a second typedef, a local, a task parameter, a
        // statement — puts the listing on the SYNTHESISED `begin`, which our
        // wrapper threshold does not always build; listing on the task_func
        // there is an AWAY, and `g157_d_sub` `emberDeclOnly157` /
        // `emberReturn157` are the two cells that convicted the first cut.
        // The TF-ITEM and CONSTRUCTOR gates are SITE 2's, repeated here
        // because this site is reached without passing through it.
        if (!tdListed157 && !tdTfItems157 && !tdCtor157 &&
            subroutineBodyItemCount157(sub) == 1)
            if (auto* tdl157 = makeStmtScopeTdListing157(sub))
                tf->Typespecs(tdl157);
        // A packed-array-of-enum local is a body-block member in Surelog's
        // model; re-parent the function-var-loop copy from the function to
        // that block (the body's begin) so both listings agree.
        if (body && (body->UhdmType() == UHDM::uhdmbegin ||
                     body->UhdmType() == UHDM::uhdmnamed_begin))
            for (auto* pav : fnBlockLocalPav)
                pav->VpiParent(body);
        if (selOwner)
            endSelTrack();
        currentTf = savedTf;
        currentSubSym = savedSubSym;
        funcRetSym = savedSym;
        funcRetRefs = savedRefs;
        funcRetSelRefs171 = savedSelRefs171;

        if (info)
            info->taskFuncs.push_back(tf);
        // A module that imports this class's home package HOISTS the class's
        // own out-of-body DEFINITION objects into its Task_funcs; record them
        // here, in listing order (see emitImportArtifacts).
        if (oob && classScope && !cloneMode) {
            classOobTfs[scopeSym9].push_back(tf);
            // ...and it carries the SAME listing key its package clone will
            // get (both come from this `member`), so a materialized group can
            // be re-sorted into the package's one source-ordered pass
            // (§ materializedPkgTfGroup).
            pkgTfOrder9[tf] = {sub.name == "new" ? 1 : 0, member.location};
        }
        // Package listing order key (see pkgTfOrder9): the clone pass and the
        // package's own free-subroutine pass feed the SAME vector, so both
        // record here.
        //
        // § dpiExportListedAtExportItem216 — for a DPI-EXPORTED free
        // subroutine the key is the EXPORT ITEM'S location, not the
        // definition's.  `pkgTfOrder9` drives the package DEF-listing re-sort
        // (`emitPackageClassMethodClones`) AND `materializedPkgTfGroup`, the
        // hoisted copy every wildcard IMPORTER of the package carries — and
        // golden's hoisted copy mirrors the package's own listing, so both
        // must read the same order.  In the corpus this key never changes an
        // order (`uvm_globals.svh:161/162` and `uvm_pkg.sv:9577/9578` are
        // adjacent items, and nothing else is declared between them); grid
        // arm B is where it is visible.
        // (r10v216) The key is the export item's ONLY when the export is written
        // ABOVE the definition — `dpiExportAbove216`, not `dpiExportSyn`, which
        // slang also sets for a BELOW export (FENCE 3 on `dpiExportItem216`).
        if (cloneMode || (pkgScope && !classScope))
            pkgTfOrder9[tf] = {sub.name == "new" ? 1 : 0,
                               dpiExportAbove216
                                   ? dpiExportAbove216->sourceRange().start()
                                   : member.location};
        // § dpiExportListedAtExportItem216 — this entry's LISTING keys: its own
        // top-level item index, and its `export "DPI-C"` item's index when it
        // has one.  Recorded 1:1 with `tfs`; the permutation is applied once
        // the walk is over, so the walk's own (creation) order is untouched.
        {
            size_t itemKey216 = kUnknown216, expKey216 = kUnknown216;
            if (!classScope && !genScope && !designScope && !cloneMode)
                if (const DpiExportOrder216* ord216 =
                        dpiExportOrder216For(sub, &itemKey216, nullptr))
                    if (dpiExportAbove216) {
                        auto e216 = ord216->exports.find(std::string(sub.name));
                        if (e216 != ord216->exports.end()) {
                            expKey216 = e216->second.first;
                            anyDpiExport216 = true;
                        }
                    }
            tfItemKey216.push_back(itemKey216);
            tfExpKey216.push_back(expKey216);
        }
        tfs->push_back(tf);
    }
    // § dpiExportListedAtExportItem216 — permute the finished listing, and the
    // DefInfo copy a module/interface view is rebuilt from, which carries the
    // same entries in the same order.
    if (anyDpiExport216) {
        auto perm216 = dpiExportListingPerm216(tfItemKey216, tfExpKey216);
        applyDpiExportPerm216(*tfs, 0, perm216);
        if (info)
            applyDpiExportPerm216(info->taskFuncs, infoBase216, perm216);
    }
    inClassBodyEmit = false;
    inBodyClassMethod88 = false;
    dpiExportPkgHome170 = nullptr;
    classBodyHomePkg75 = nullptr;
    pkgFreeSubHomePkg117 = nullptr;
    // § unitTaskNotListed408 (R11U408_UNITTASK_OFF; cases
    // tools/probe/r11u408repro/cases/UT; sv-tests hdlconvertor std2017
    // p230, p332, p530) — a `$unit` TASK is not on the design's vpiTaskFunc:
    // golden lists every `$unit` function there and no task at all (UT ut01,
    // ut04, ut05 against the function controls ut03, ut06).  The task object
    // is still built, so a call to it keeps its link (golden writes that call
    // as an unlinked func_call, UT ut02: the call site is the expression
    // ground's, § unitFwdCallNoLink403's sibling); only the listing drops it.
    // § unitTaskListed556 (r11u556, R11U556_UNITTASKLISTED_OFF; cases
    // tests/probe/r11u556repro/cases/UT) supersedes § unitTaskNotListed408 on
    // this matrix: Surelog v1.92 compiles a `$unit` task onto the FileContent
    // like a `$unit` function (CompileFileContent.cpp:66 adds
    // paTask_declaration to the collected kinds, :122-138 compiles it, commit
    // 36d9a5bcbe), and the design's vpiTaskFunc lists it in source order with
    // the functions (golden r11u408repro UT ut04: twice, t2).
    if (designScope && !g_unitOobEmit402 && lawOn(408, "R11U408_UNITTASK_OFF") &&
        !lawOn(556, "R11U556_UNITTASKLISTED_OFF"))
        tfs->erase(std::remove_if(tfs->begin(), tfs->end(),
                                  [&](UHDM::task_func* t) {
                                      if (!t || t->UhdmType() != UHDM::uhdmtask)
                                          return false;
                                      lawTrace(408, "unitTaskNotListed408",
                                               std::string(t->VpiName()));
                                      return true;
                                  }),
                   tfs->end());
    if (!tfs->empty()) {
        if (cloneMode) {
            if (auto* ex0 = pkgClassTfClone->Task_funcs())
                for (auto* t0 : *tfs)
                    ex0->push_back(t0);
            else
                pkgClassTfClone->Task_funcs(tfs);
        }
        else if (genScope)
            ((UHDM::gen_scope*)m)->Task_funcs(tfs);
        else if (designScope)
            ((UHDM::design*)m)->Task_funcs(tfs);
        else if (classScope)
            ((UHDM::class_defn*)m)->Task_funcs(tfs);
        else {
            auto* inst9 = (UHDM::instance*)m;
            if (auto* ex9 = inst9->Task_funcs())
                for (auto* t9 : *tfs)
                    ex9->push_back(t9);
            else
                inst9->Task_funcs(tfs);
        }
    }
    pkgScopeInst = savedPkgInst;
}

// § evalStampFollowsLocalTs691 (r11u691, R11U691_STAMPFOLLOW_OFF; the law
// is at the assignment arm of § evalFuncLocalLitTs497's replay) — each
// stamp a local variable's typespec gave, with that variable.
static std::vector<std::pair<UHDM::ref_typespec*, const UHDM::variables*>>& stampFollowRec691() {
    static std::vector<std::pair<UHDM::ref_typespec*, const UHDM::variables*>> v;
    return v;
}
// Re-points a stamp at its variable's final typespec when that is a typedef
// copy whose Typedef_alias names the object the stamp holds (the only shape
// measured: cases LS).  Called from uhdm_main.cpp once the design is done.
void stampFollow691() {
    static const bool on = lawOn(691, "R11U691_STAMPFOLLOW_OFF");
    for (auto& [rt, v] : stampFollowRec691()) {
        if (!on || !rt || !v || !v->Typespec())
            continue;
        auto* now = v->Typespec()->Actual_typespec();
        auto* was = rt->Actual_typespec();
        if (!now || !was || now == was || now->UhdmType() != was->UhdmType())
            continue;
        auto* al = now->Typedef_alias();
        if (!al || al->Actual_typespec() != was)
            continue;
        // § stampFollowOwnPkgTd691v (v11u691, R11V691_STAMPOWNPKG_OFF) — the
        // copy golden stamps is the one of a typedef of the function's OWN
        // package (`pk::w_t` local in a pk function: golden `w_t`).  A local
        // of ANOTHER package's typedef (`pq::h_t` in a pk function) keeps
        // golden's use-site `pq::h_t` (no unqualified `h_t` in golden at all;
        // ours re-typed the local to one, another cause), so the stamp stays.
        // Pair tests/probe/r11u691repro/LS/l01_pkg_fn against
        // tools/probe/v11u691repro/cases/SF/s02_other_pkg_typedef.
        if (fixOn(691, "R11V691_STAMPOWNPKG_OFF")) {
            const UHDM::any* pk691 = v;
            while (pk691 && pk691->UhdmType() != UHDM::uhdmpackage)
                pk691 = pk691->VpiParent();
            std::string_view wn691 = was->VpiName();
            std::string want691 = pk691 ? std::string(pk691->VpiName()) + "::" : std::string();
            if (want691.empty() || wn691.substr(0, want691.size()) != want691) {
                lawTrace(691, "§ stampFollowOwnPkgTd691v abstain", std::string(v->VpiName()));
                continue;
            }
        }
        lawTrace(691, "§ evalStampFollowsLocalTs691", std::string(v->VpiName()));
        rt->Actual_typespec(const_cast<UHDM::typespec*>(now));
    }
    stampFollowRec691().clear();
}

// § foldBindsLocalTdClone718 (r11u718, R11U718_FOLDLOCALTD_OFF; grid
// tools/probe/r11u718repro/cases/G, cases tests/probe/r11u718repro/cases/G)
// — A PARAMETER FOLDED FROM A CALL WHOSE VALUE WAS STORED UNDER A LOCAL OF
// ITS OWN PACKAGE'S TYPEDEF BINDS A CLONE OF THE LOCAL'S COPY, WHOSE ALIAS
// IS A CLONE OF THE PACKAGE TYPEDEF NAMED BY ITS BARE NAME.  The local of a
// package function typed `v_t` carries the listing's own copy `v_t` (alias
// `pk::v_t`, the copy evalStampFollowsLocalTs691 re-points the body's stamps
// at); the value the run stored under it is stamped with that copy
// (ExprEval::setValueInInstance, UHDM templates/ExprEval.cpp:7882-7895), and
// the elaborated parameter takes a uniquified deep clone of it
// (ref_typespec::DeepCopy with uniquifyTypespec clones the alias's actual
// too), written before the package's typedef took its `pk::` name.
// Golden G g01 (typed `pk::v_t` parameter: `v_t` -> alias `v_t`, no alias
// below) against tools/probe/r11u718repro/cases/G g15 (the local written
// `logic [3:0]`: no alias, the base's bind equal); an untyped parameter
// (g05), a `logic [3:0]` parameter (g07), two instances (g08), a
// generate-for (g09), a wildcard import (g12), a `parameter` (g13), a
// wider typedef (g14) and the override relay (g10) alike.  Abstains: the
// function's own value (`return n + 1`, g04: golden binds an alias-less
// `v_t`), a continuous assignment's fold (g03: golden's alias is the
// package typedef itself under a scope-named reference), a local of
// ANOTHER package's typedef (g06, as evalStampFollowsLocalTs691's verifier
// found).  Called from uhdm_main.cpp after stampFollow691.
void foldLocalTdClone718(UHDM::Serializer& s) {
    static const bool on = lawOn(718, "R11U718_FOLDLOCALTD_OFF");
    for (auto& e : foldLocalTd718()) {
        if (!on || !e.c || !e.var || !e.was || !e.var->Typespec())
            continue;
        auto* old = e.c->Typespec();
        if (!old)
            continue;
        auto* now = e.var->Typespec()->Actual_typespec();
        if (!now || now == e.was || now->UhdmType() != e.was->UhdmType() ||
            now->UhdmType() != UHDM::uhdmlogic_typespec)
            continue;
        auto* al = now->Typedef_alias();
        if (!al || al->Actual_typespec() != e.was)
            continue;
        // the typedef of the function's own package (`pk::` of the local's
        // package), as evalStampFollowsLocalTs691 found it
        const UHDM::any* pk = e.var;
        while (pk && pk->UhdmType() != UHDM::uhdmpackage)
            pk = pk->VpiParent();
        std::string_view wn = e.was->VpiName();
        const std::string want = pk ? std::string(pk->VpiName()) + "::" : std::string();
        if (want.empty() || wn.substr(0, want.size()) != want) {
            lawTrace(718, "§ foldBindsLocalTdClone718 abstain", std::string(e.var->VpiName()));
            continue;
        }
        UHDM::ElaboratorContext ctx(&s, false, /*muteErrors=*/true);
        auto* a = (UHDM::typespec*)UHDM::clone_tree(now, &ctx);
        auto* b = (UHDM::typespec*)UHDM::clone_tree(e.was, &ctx);
        if (!a || !b || !a->Typedef_alias())
            continue;
        b->VpiName(std::string(wn.substr(want.size())));
        b->VpiParent(a->Typedef_alias());
        a->Typedef_alias()->Actual_typespec(b);
        // a fresh reference: the constant's may be shared with the parameter
        auto* rt = s.MakeRef_typespec();
        rt->VpiParent(e.c);
        rt->VpiName(old->VpiName());
        rt->VpiFullName(old->VpiFullName());
        rt->Actual_typespec(a);
        a->VpiParent(rt);
        e.c->Typespec(rt);
        lawTrace(718, "§ foldBindsLocalTdClone718", std::string(e.var->VpiName()));
    }
    foldLocalTd718().clear();
}

// § evalFuncLocalLitTs497 (r11u497) — THE DECLARED TYPESPEC A CALL EVALUATION
// LEAVES ON THE LITERAL IT STORES AS A SUBROUTINE LOCAL'S VALUE.
//
// Surelog v1.88 bumped UHDM to 9e76e2d ("ExprEval: struct-local member writes
// reach the whole value", Surelog 481031e3b1 #4161).  Its
// `ExprEval::setValueInInstance` (third_party/Surelog/third_party/UHDM/
// templates/ExprEval.cpp:7876-7896) now ends the integer-valued, plain-name
// arm with
//     if (c->Typespec() == nullptr) { lts = local_vars[lhsname] (else the
//       Lhs expression's own typespec); c->Typespec(new ref_typespec -> lts); }
// where `c` is the reduced right-hand side.  `reduceExpr` hands a constant
// back as ITSELF, so for `t = 5;` (and `int t = 5;`, compiled as the same
// assignment, CompileStmt.cpp:1278-1293) `c` IS the body's own literal: the
// stamp lands on the definition's statement tree and stays there.
// `evalStmt`'s return arm (ExprEval.cpp:8263-8275) stores the returned value
// through the same call under the function's name, whose `local_vars` entry
// is the return typespec (evalFunc, :8535-8550), so `return 7;` is stamped
// with the return type.  Formals are in `local_vars` too (:8427).
//
// Surelog runs `evalFunc` on a call it REDUCES — a continuous assignment, a
// parameter value or override, a declared type's range, a generate condition,
// and the calls in a PACKAGE function's direct `return` (compiled with
// Reduce::Yes in the elaborated package, § pkgRetTopCallArgFormalTs8) — never
// on a call reached only through a procedural statement (§ elabInvoked's
// distinction), and only a call reduceExpr REACHES from the reduced root
// (topReach497: grid E).  It runs the body with the actual values it can
// reduce, statement by statement, and the stamps are whatever assignments
// that run REACHED (golden grid tools/probe/r11u497repro/README.md, cases
// A-E; the equal cells in tests/probe/r11u497repro/cases):
//   * an unvalued formal read, a parameter read on a right-hand side, a select
//     or member Lhs, a real or x/z literal does not stop the run (a08, c01,
//     d04, c06, c07, c13, b13); a string literal is stamped too (d05, d06);
//   * an `if`, `case`, `while` or `for` condition that does not reduce stops
//     it (b05, c16), and so does any operation over a parameter in a
//     condition (d01, d03, d11, d12, c08) — a BARE parameter name reads its
//     definition literal (d02, d10); a system task or a call statement stops
//     it (c05);
//   * an `if` takes its arm by `value > 0` (c09), a `case` compares item by
//     item and never runs `default` (c02), loops run (b06, c10, c12);
//   * a compound `+= -= *= /=` copies its operand first (UHDM #1162,
//     ExprEval.cpp:7415), every other compound operator stores — and
//     stamps — the literal (b08, c03);
//   * nested calls are evaluated and stamped too (b04, c11).
// The stamp is on the objects the evaluated function owns: the definition
// listing of a module, interface or program (shared by its instances), the
// generate scope's own listing, the compilation unit's listing, and a
// package's ELABORATED listing only (a12, b12, d07: the `getUnElabPackage()`
// twin is never evaluated).
//
// Anything this replay cannot model ABSTAINS by stopping the run early: a
// statement it does not know, a value it cannot read, a recursion, a class
// method, a task.  Stopping early can only leave a golden stamp out, never
// add one.
// R11U497_EVALLOCAL_OFF.
// ExprEmit.cpp: § evalFuncOpReduceGate195's path test, which § evalFuncXorReduces497
// amends for v1.88 — whether reduceExpr reaches `call` from `root`.
bool evalOpPathOk195(const slang::ast::Expression& root, const slang::ast::Expression& call,
                     const std::set<const slang::ast::Symbol*>& assigned, bool sibling,
                     bool allowCall);
namespace {
struct Emu497 {
    // stamps the literal (first stamp wins) and returns whose declared type
    // the literal now carries
    std::function<const slang::ast::Symbol*(const Expression&, const slang::ast::Symbol*, int)>
        stamp;
    // the owner an earlier stamp gave the literal, null when none (no stamp)
    std::function<const slang::ast::Symbol*(const Expression&)> stamped;
    // the result of the last run of each call: whose declared type the
    // returned constant carries (null when the run did not return a value)
    std::map<const CallExpression*, const slang::ast::Symbol*> retOwner;
    // § evalFuncSelBinForm553: the calls whose returned constant is the
    // BIN-form object a select wrote or read (see selBinOn553)
    std::map<const CallExpression*, int> retBin553;   // the BIN width
    // § typedParamRetLitSize646: the calls whose returned constant IS a body
    // literal (the object a store left in the return variable, uncopied)
    std::map<const CallExpression*, const Expression*> retLit646;
    static bool retLitOn646() {
        static const bool on = lawOn(646, "R11U646_RETLITSIZE_OFF");
        return on;
    }
    // a parameter's DEFINITION literal (§ srlgUnvaluedActualLitRetFold8's reader)
    std::function<bool(const slang::ast::Symbol&, uint64_t&)> defParam;
    std::set<const SubroutineSymbol*> active;
    // § paramActInstVal521: the call being run at the top is reached from a
    // PARAMETER initializer (its actuals read the instance's values)
    bool paramRoot521 = false;
    // § qualStampSelLhsAbstains712v: the subroutines a continuous
    // assignment with a select left side calls
    std::set<const slang::syntax::SyntaxNode*> selLhsSubs712v;
    // § paramRootCondReads575 verifier fix (R11V575_TDEFROOT_OFF): the call
    // being run is a typedef dimension's that Surelog does not run with the
    // instance (conditions keep parameters off)
    bool condSkip575 = false;
    // § evalFuncEnumCond521: a condition, case expression or case item is
    // being read (enum values hold their value)
    bool enums521 = false;
    static bool enumCondOn521() {
        static const bool on = lawOn(521, "R11U521_ENUMCOND_OFF");
        return on;
    }
    // § evalFuncRecurse521: the re-entries of a function already running
    int recDepth521 = 0;
    // verifier fix R11V521_RECBUDGET_OFF (v11u521) — the steps of a recursive
    // re-entry are counted against a budget of their own, reset at every root
    // call: one deep recursion (fib(24)) no longer spends the design-wide
    // kMaxSteps that every later call's run needs (golden
    // tools/probe/v11u521repro/cases/R q03: `t = 5` of the next function,
    // stamped by the pristine binary, lost by the first patch)
    long recSteps521 = 0;
    static constexpr long kMaxRecSteps521 = 200000;
    bool tick() {
        static const bool fix = lawFixOn(521, "R11V521_RECBUDGET_OFF");
        if (fix && recDepth521 > 0)
            return ++recSteps521 > kMaxRecSteps521;
        return ++steps > kMaxSteps;
    }
    std::map<const SubroutineSymbol*, bool> pureBody;
    long steps = 0;
    static constexpr long kMaxSteps = 200000;

    static bool isLocalOf(const slang::ast::Symbol& sym, const SubroutineSymbol& sub) {
        const slang::ast::Scope* sc = sym.getParentScope();
        while (sc) {
            auto& ss = sc->asSymbol();
            if (&ss == (const slang::ast::Symbol*)&sub)
                return true;
            if (ss.kind != SymbolKind::StatementBlock)
                return false;
            sc = ss.getParentScope();
        }
        return false;
    }
    // Every name the expression reads is the subroutine's own (a formal, a
    // local, the return variable), every call is to a user subroutine whose
    // body is pure in the same sense.  Anything else is a value this replay
    // does not read the way Surelog does.
    // `params`: a right-hand side also reads parameters and enum values (golden
    // d04 `t = P`, VM/im_xor `r = a ^ N`); a condition does not (d01, c08).
    bool pureExpr(const Expression& e, const SubroutineSymbol& sub, bool params = false) {
        bool ok = true;
        e.visit(makeVisitor(
            [&](auto& v, const slang::ast::NamedValueExpression& nv) {
                if (!isLocalOf(nv.symbol, sub) &&
                    !(params && (nv.symbol.kind == SymbolKind::Parameter ||
                                 nv.symbol.kind == SymbolKind::EnumValue)) &&
                    !(enums521 && nv.symbol.kind == SymbolKind::EnumValue))
                    ok = false;
                v.visitDefault(nv);
            },
            [&](auto& v, const slang::ast::HierarchicalValueExpression& hv) {
                ok = false;
                v.visitDefault(hv);
            },
            [&](auto& v, const CallExpression& ce) {
                auto* sp = std::get_if<const SubroutineSymbol*>(&ce.subroutine);
                if (!sp || !*sp ||
                    !(pureSub(**sp) || (callsRan710 && ranOk710.count(&ce))))
                    ok = false;
                v.visitDefault(ce);
            }));
        return ok;
    }
    // § storeCallValued710 (r11u710, R11U710_STORECALL_OFF) — A CALL
    // THIS REPLAY RAN TO A VALUE IS A VALUED OPERAND OF A STORE: of a select
    // write (below) and of a plain-name store (assign: `t = g(k)` leaves `t`
    // valued, so a later write that reads `t` goes on; golden cases/R r02,
    // uhdm2rtlil const_func_case_chain `lanefmts = get_conv_lane_formats(..)`
    // read by `res[ifmt] |= .. lanefmts[fmt] ..`).
    // setValueInInstance reduces the right side of `s[i] = <expr>` (and of
    // `s[i] op= <expr>`) with reduceExpr, whose func_call arm runs evalFunc
    // and hands back the returned constant (UHDM templates/ExprEval.cpp
    // func_call arm, evalFunc :8363): a call that returns a value is a value
    // there like a literal, so the write is the select write § selLhsRootWrite559
    // models (only the root name is written, the index names stay read) and
    // the run goes on to the next iteration, stamping every later literal
    // (golden tools/probe/r11u710repro/cases/S: s11, s04, s06, s17 against
    // s12 / s03 where a plain-name write already went on).  pureSub rejects
    // a callee that reads an enum value or a package parameter (a `case`
    // over enum items), although the replay itself runs it; the calls of
    // the statement's own run that returned a value (ranOk710, filled by
    // nestedCalls) count as pure while callsRan710 is set.
    static bool selWriteCallOn710() {
        static const bool on = lawOn(710, "R11U710_STORECALL_OFF");
        return on;
    }
    bool callsRan710 = false;
    std::set<const CallExpression*> ranOk710;
    // § compoundSelWriteGoesOn710 (r11u710, R11U710_COMPOUNDSEL_OFF) — A
    // COMPOUND SELECT WRITE IS A SELECT WRITE.  `s[i] |= v` (any compound
    // operator) reaches setValueInInstance's bit_select / part_select arm
    // like `s[i] = v`: only the root name is written, the index names stay
    // read, so the run goes on past it with a valued `v` and every later
    // literal is stamped (golden cases/S s13, s14, s18 against the old rule
    // that dropped the index and stopped the loop), and the written local is
    // the BIN-form object § evalFuncSelBinForm553 tracks (s15:
    // `s[f] |= 1'b1` folds to 5'b11111).  A local that holds no value when
    // the compound write reads it is not kept (golden s14 reads it as 0
    // where IEEE 1800-2017 6.8 gives x): no fold is written from it.
    static bool shadowSelOn710() {
        static const bool on = lawOn(710, "R11U710_SHADOWSELVAL_OFF");
        return on;
    }
    static bool compoundSelOn710() {
        static const bool on = lawOn(710, "R11U710_COMPOUNDSEL_OFF");
        return on;
    }
    bool pureSub(const SubroutineSymbol& sub) {
        auto it = pureBody.find(&sub);
        if (it != pureBody.end())
            return it->second;
        // a recursion is not pure (§ evalFuncRecurse521: it is, slang's own
        // evaluator runs it, when the rest of the body is)
        static const bool rec521 = lawOn(521, "R11U521_RECURSE_OFF");
        pureBody[&sub] = rec521;
        bool ok = sub.subroutineKind == slang::ast::SubroutineKind::Function;
        if (ok) {
            body557(sub).visit(makeVisitor(
                [&](auto& v, const slang::ast::NamedValueExpression& nv) {
                    if (!isLocalOf(nv.symbol, sub))
                        ok = false;
                    v.visitDefault(nv);
                },
                [&](auto& v, const slang::ast::HierarchicalValueExpression& hv) {
                    ok = false;
                    v.visitDefault(hv);
                },
                [&](auto& v, const CallExpression& ce) {
                    auto* sp = std::get_if<const SubroutineSymbol*>(&ce.subroutine);
                    if (!sp || !*sp || !pureSub(**sp))
                        ok = false;
                    v.visitDefault(ce);
                }));
        }
        pureBody[&sub] = ok;
        return ok;
    }

    struct Frame {
        slang::ast::EvalContext* ctx;
        const SubroutineSymbol* sub;
        bool invalid = false, ret = false, brk = false, cont = false;
        // whose declared type the constant stored for each local carries
        std::map<const slang::ast::Symbol*, const slang::ast::Symbol*> own;
        // § evalFuncLocalLitTs497, verifier fix R11V497_SHADOW_OFF — the
        // names the caller chain had already stored when this call started.
        // evalFunc seeds its `vars` map from the caller scope's param_assigns
        // (ExprEval.cpp evalFunc: `vars.emplace(Lhs name, tps)` with the
        // cloned parameter's null typespec) BEFORE its own Variables(), and
        // emplace keeps the first entry: a callee local with such a name has
        // local_vars[name] == nullptr, so setValueInInstance attaches nothing
        // (golden v11u497 h13 h14 h15, k62 k63: `t = 5` in g, called by an f
        // that stored its own `t` first, stays bare).
        std::set<std::string_view> shadow;
        // § evalFuncPatElemTs537: the assignment pattern a fixed-size unpacked
        // local (or formal) holds as its value
        std::map<const slang::ast::Symbol*, const Expression*> pat537;
        // § evalFuncSelBinForm553: the locals whose stored constant is BIN form
        std::map<const slang::ast::Symbol*, int> bin553;   // the BIN width
        // § typedParamRetLitSize646: the body literal whose object a local
        // holds as its value (stored verbatim, no arithmetic copy since)
        std::map<const slang::ast::Symbol*, const Expression*> lit646;
        // § varSelWriteClobbers559: per unpacked local array, the entries
        // setValueInInstance keeps under its name, in list order: an
        // array_expr (one value per element) or a whole-variable constant
        struct Ent559 {
            bool whole = false;
            std::vector<std::optional<uint64_t>> elems;
            uint64_t value = 0;
        };
        std::map<const slang::ast::ValueSymbol*, std::vector<Ent559>> ent559;
        // the last store of the function's value was a fresh reduction
        bool retFresh559 = false;
        // § patStoreBinFold606: the locals whose BIN mark (bin553) an
        // assignment-pattern store set
        std::set<const slang::ast::Symbol*> pat606;
        // § patStoreBinFold606 (verifier, R11V606_NOFOLD_OFF): the variables
        // the body reads or writes a member of (filled on first use)
        std::set<const slang::ast::Symbol*> memb606v;
        bool memb606vDone = false;
        // § evalFuncUnvaluedOpStops702: the formals whose actual reads a
        // signal (a net, a variable, a port, or such a formal of the caller)
        std::set<const slang::ast::Symbol*> sigArg702;
    };
    // § varSelWriteClobbers559 (r11u559, R11U559_VARSELCLOB_OFF) — A
    // SELECT-OF-SELECT WRITE OF A FUNCTION-LOCAL UNPACKED ARRAY REPLACES THE
    // WHOLE VARIABLE.  Surelog compiles `st[i][j] = v` with a var_select Lhs,
    // which no arm of ExprEval::setValueInInstance handles: it takes the
    // plain-name `else` (third_party/Surelog/third_party/UHDM/templates/
    // ExprEval.cpp:7828-7836), ERASES the first param_assign named `st` and
    // pushes the reduced `v` as `st`'s whole value (:7898-7903).  An element
    // write `st[k] = v` (the bit_select arm of an array_var, :6932-6968,
    // UHDM #1161) updates the first param_assign of `st` whose value is an
    // array_expr, or pushes a new one; a read `st[k]` takes the FIRST
    // param_assign named `st` (getValue, :383-405): an array_expr's element
    // k, or bit k of a whole constant (0 past its width).  Golden grid
    // tools/probe/r11u559repro/cases/V: v01 (uhdm2rtlil func_local_array's
    // body, automatic) and v04 fold to the value this model gives (2, 1)
    // where slang's evaluator gives 2 and 5; v02 v05 return the read bit
    // itself (a located BIN constant, not modelled: abstains).  Only a body
    // of plain statements with no user call, every array an [N] / [0:N-1]
    // array of integral elements of at most 64 bits, every value known, and
    // a function value stored last by a reduced binary operation whose
    // result does not depend on operand widths (^ | & + - *).
    bool clobber559 = false;
    std::optional<slang::SVInt> lastRet559;
    static bool clobberOn559() {
        static const bool on = lawOn(559, "R11U559_VARSELCLOB_OFF");
        return on;
    }
    // the unpacked local array the model tracks: [N] or [0:N-1] of integral
    // elements no wider than 64 bits, a local of the subroutine
    static const slang::ast::ValueSymbol* arr559(const Expression& b0, const SubroutineSymbol& sub) {
        auto& b = stripImplicitConv(b0);
        if (b.kind != ExpressionKind::NamedValue)
            return nullptr;
        auto& sym = b.as<slang::ast::NamedValueExpression>().symbol;
        if (sym.kind != SymbolKind::Variable || !isLocalOf(sym, sub))
            return nullptr;
        auto& t = sym.as<slang::ast::ValueSymbol>().getType().getCanonicalType();
        if (t.kind != SymbolKind::FixedSizeUnpackedArrayType)
            return nullptr;
        auto& at = t.as<slang::ast::FixedSizeUnpackedArrayType>();
        if (at.range.left != 0 || at.range.right < 0 || at.range.width() > 4096)
            return nullptr;
        auto& et = at.elementType.getCanonicalType();
        if (!et.isIntegral() || et.getBitWidth() > 64)
            return nullptr;
        return &sym.as<slang::ast::ValueSymbol>();
    }
    // § varSelWriteClobbers559, verifier fix (v11u559): the right-hand sides
    // of a clobber whose stored constant reads back bit k (getWordSize 1, a
    // descending range; see write559): a literal or a bit / part select of a
    // formal (a fresh constant that takes the element typespec: a bit or
    // logic scalar or one-dimensional vector element; an int / integer
    // element only for a sized literal of at most 32 bits, getWordSize's
    // VpiSize > 32 rule), or a formal itself (its own typespec: a bit or
    // logic scalar or descending one-dimensional vector).
    static bool clobRhs559(const Expression& rs, const slang::ast::ValueSymbol& arr,
                           const SubroutineSymbol& sub) {
        auto vec1 = [](const slang::ast::Type& t0, bool descOnly) {
            auto& t = t0.getCanonicalType();
            if (t.kind == SymbolKind::ScalarType)
                return true;
            if (t.kind != SymbolKind::PackedArrayType)
                return false;
            auto& pa = t.as<slang::ast::PackedArrayType>();
            return pa.elementType.getCanonicalType().kind == SymbolKind::ScalarType &&
                   (!descOnly || pa.range.left >= pa.range.right);
        };
        auto formal = [&](const Expression& e) -> const slang::ast::FormalArgumentSymbol* {
            auto& x = stripImplicitConv(e);
            if (x.kind != ExpressionKind::NamedValue)
                return nullptr;
            auto& s = x.as<slang::ast::NamedValueExpression>().symbol;
            if (s.kind != SymbolKind::FormalArgument)
                return nullptr;
            for (auto* fa : sub.getArguments())
                if (fa == &s)
                    return fa;
            return nullptr;
        };
        auto& et = arr.getType().getCanonicalType().as<slang::ast::FixedSizeUnpackedArrayType>()
                       .elementType.getCanonicalType();
        if (rs.kind == ExpressionKind::NamedValue) {
            auto* fa = formal(rs);
            return fa && vec1(fa->getType(), true);
        }
        if (rs.kind == ExpressionKind::ElementSelect || rs.kind == ExpressionKind::RangeSelect) {
            auto& base = rs.kind == ExpressionKind::ElementSelect
                             ? rs.as<slang::ast::ElementSelectExpression>().value()
                             : rs.as<slang::ast::RangeSelectExpression>().value();
            return formal(base) && vec1(et, false);
        }
        if (rs.kind == ExpressionKind::IntegerLiteral) {
            if (vec1(et, false))
                return true;
            auto& lit = rs.as<slang::ast::IntegerLiteral>();
            return et.kind == SymbolKind::PredefinedIntegerType &&
                   (et.as<slang::ast::PredefinedIntegerType>().integerKind ==
                        slang::ast::PredefinedIntegerType::Int ||
                    et.as<slang::ast::PredefinedIntegerType>().integerKind ==
                        slang::ast::PredefinedIntegerType::Integer) &&
                   !lit.isDeclaredUnsized && lit.type->getBitWidth() <= 32;
        }
        return false;
    }
    // the frame's value of a tracked array: the first entry, as slang reads it
    void materialize559(Frame& f, const slang::ast::ValueSymbol* vs) {
        auto& ents = f.ent559[vs];
        if (ents.empty()) {
            if (f.ctx->findLocal(vs))
                f.ctx->deleteLocal(vs);
            return;
        }
        auto& at = vs->getType().getCanonicalType().as<slang::ast::FixedSizeUnpackedArrayType>();
        auto& et = at.elementType;
        auto w = (bitwidth_t)et.getBitWidth();
        slang::ConstantValue arr = vs->getType().getDefaultValue();
        auto els = arr.elements();
        auto& e0 = ents.front();
        for (size_t k = 0; k < els.size(); k++) {
            if (e0.whole)
                els[k] = slang::SVInt(w, k < 64 ? (e0.value >> k) & 1 : 0, et.isSigned());
            else if (k < e0.elems.size() && e0.elems[k])
                els[k] = slang::SVInt(w, *e0.elems[k], et.isSigned());
            else
                els[k] = slang::SVInt::createFillX(w, et.isSigned());
        }
        if (auto* p = f.ctx->findLocal(vs))
            *p = std::move(arr);
        else
            f.ctx->createLocal(vs, std::move(arr));
    }
    // a select Lhs on a tracked array, run the way setValueInInstance stores
    // it; false when the Lhs is not one (the ordinary path runs)
    bool write559(Frame& f, const slang::ast::AssignmentExpression& ae) {
        const Expression* b = &stripImplicitConv(ae.left());
        const Expression* outer = b;
        int depth = 0;
        while (b->kind == ExpressionKind::ElementSelect) {
            b = &stripImplicitConv(b->as<slang::ast::ElementSelectExpression>().value());
            ++depth;
        }
        auto* vs = depth ? arr559(*b, *f.sub) : nullptr;
        if (!vs)
            return false;
        if (ae.isCompound()) {
            f.invalid = true;
            return true;
        }
        auto v = eval(f, ae.right(), true);
        if (!v || v->integer().getActiveBits() > 64) {
            f.invalid = true;
            return true;
        }
        // § varSelWriteClobbers559, verifier fix (v11u559, R11V559_CLOBSHAPE_OFF)
        // — Surelog stores the RIGHT-HAND SIDE AS REDUCED, NOT CONVERTED to the
        // target: setValueInInstance keeps the reduced constant `c` itself
        // (ExprEval.cpp:7417, :7672, :7912-7917), so `st[0] = 8'hF3` on a
        // 4-bit element reads back 243 and `st[1][2] = 4'b1010` clobbers st
        // with 1010 (golden v11u559 R r11 r14, W w35). slang's ae.right()
        // is already converted to the target's width, so the value the model
        // stores is the self-determined right-hand side; a negative one
        // (INT:-1, whose bit string the model does not hold) abstains, and an
        // element write wider than the element abstains (the guard below was
        // meant to, but read the converted value). A read `st[k]` of a whole
        // clobber is reduceBitSelect (:2054-2154) with getWordSize (:2860)
        // of the stored constant's typespec: the right-hand side's own (a
        // formal's, evalFunc :8478-8484) or, for a literal or a fresh
        // select, the array's element typespec (:7896-7910). Bit k is the
        // model only when that word size is 1 and the range descends
        // (golden: byte / shortint / longint / bit [1:0][3:0] elements keep
        // the call, an int element or an int / byte formal reads a 32 / 8
        // bit word: v11u559 X *_wide, R r01-r03 r08), so the clobber is
        // modelled only for those right-hand sides.
        if (fixOn(559, "R11V559_CLOBSHAPE_OFF")) {
            auto& rs = stripImplicitConv(ae.right());
            auto sv = eval(f, rs, true);
            if (!sv || (sv->integer().isSigned() && sv->integer().isNegative()) || sv->integer().getActiveBits() > 64 ||
                (depth == 1 &&
                 sv->integer().getActiveBits() >
                     vs->getType().getCanonicalType().as<slang::ast::FixedSizeUnpackedArrayType>()
                         .elementType.getBitWidth()) ||
                (depth > 1 && !clobRhs559(rs, *vs, *f.sub))) {
                f.invalid = true;
                return true;
            }
            v = std::move(sv);
        }
        uint64_t val = *v->integer().as<uint64_t>();
        auto& ents = f.ent559[vs];
        if (depth == 1) {
            auto& at = vs->getType().getCanonicalType().as<slang::ast::FixedSizeUnpackedArrayType>();
            auto ix = eval(f, outer->as<slang::ast::ElementSelectExpression>().selector());
            int64_t k = ix ? sval(*ix) : -1;
            // a value wider than the element: slang truncates, Surelog keeps it
            if (k < 0 || k >= (int64_t)at.range.width() ||
                v->integer().getActiveBits() > at.elementType.getBitWidth()) {
                f.invalid = true;
                return true;
            }
            Frame::Ent559* ae559 = nullptr;
            for (auto& e : ents)
                if (!e.whole) {
                    ae559 = &e;
                    break;
                }
            if (!ae559) {
                ents.emplace_back();
                ae559 = &ents.back();
            }
            if (ae559->elems.size() <= (size_t)k)
                ae559->elems.resize((size_t)k + 1);
            ae559->elems[(size_t)k] = val;
        }
        else {
            if (!ents.empty())
                ents.erase(ents.begin());
            Frame::Ent559 e;
            e.whole = true;
            e.value = val;
            ents.push_back(std::move(e));
        }
        materialize559(f, vs);
        return true;
    }
    // every read of a tracked array is an element select (a whole read or a
    // select of a select is not modelled)
    bool reads559(Frame& f, const Expression& e) {
        if (!clobber559 || f.ent559.empty())
            return true;
        auto tracked = [&](const slang::ast::Symbol* s) {
            for (auto& kv : f.ent559)
                if ((const slang::ast::Symbol*)kv.first == s)
                    return true;
            return false;
        };
        // the expressions a select or member access reads from
        std::set<const Expression*> selFrom;
        e.visit(makeVisitor(
            [&](auto& v, const slang::ast::ElementSelectExpression& x) {
                selFrom.insert(&stripImplicitConv(x.value()));
                v.visitDefault(x);
            },
            [&](auto& v, const slang::ast::RangeSelectExpression& x) {
                selFrom.insert(&stripImplicitConv(x.value()));
                v.visitDefault(x);
            },
            [&](auto& v, const slang::ast::MemberAccessExpression& x) {
                selFrom.insert(&stripImplicitConv(x.value()));
                v.visitDefault(x);
            }));
        std::set<const Expression*> okRead;
        e.visit(makeVisitor([&](auto& v, const slang::ast::ElementSelectExpression& x) {
            auto& b = stripImplicitConv(x.value());
            if (b.kind == ExpressionKind::NamedValue && !selFrom.count(&x))
                okRead.insert(&b);
            v.visitDefault(x);
        }));
        bool ok = true;
        e.visit(makeVisitor([&](auto& v, const slang::ast::NamedValueExpression& x) {
            if (tracked(&x.symbol) && !okRead.count(&x))
                ok = false;
            v.visitDefault(x);
        }));
        return ok;
    }
    // § evalFuncSelBinForm553 (r11u553, R11U553_SELBIN_OFF) — A VALUE A SELECT
    // WROTE OR READ IS STORED IN BINARY FORM, AND A FOLDED CALL THAT RETURNS
    // IT VERBATIM IS A vpiBinaryConst.  ExprEval::setValueInInstance's
    // part_select and bit_select Lhs arms rebuild the whole variable as a
    // fresh `BIN:<bits>` constant of the declared width, decompile the bare
    // bits (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:
    // 7543-7608 and 7609-7768); reduceExpr's part_select and
    // indexed_part_select arms read a constant-valued name the same way
    // (ExprEval.cpp:6907-6947, 6948-7000).  A plain name read hands the stored
    // object on, `return <name>` stores it under the function's name, and
    // evalFunc returns it (cloned for a logic return, :8649-8684), so the
    // continuous assignment's folded Rhs is that BIN constant.  Golden
    // NestedFuncSameFormal `d[1] = g[0]; d[0] = g[1]; return d;` (BIN:11),
    // PartSelectDeclRange / uhdm2rtlil negative_lsb_range_select
    // `return cnt[9:0]` (BIN:0000000000); grid tools/probe/r11u553repro/cases/F.
    // An operation over the value (f06) or a later whole write (f09) stores a
    // reduced integer and abstains.
    static bool selBinOn553() {
        static const bool on = lawOn(553, "R11U553_SELBIN_OFF");
        return on;
    }
    // § patStoreBinFold606 (the site is in assign below)
    static bool patBinOn606() {
        static const bool on = lawOn(606, "R11U606_PATBIN_OFF");
        return on;
    }
    // the plain local a select names: `t[7:4]`, `t[2 +: 4]`, `t[5]` (a write) over a
    // packed integral local of the subroutine itself (not an unpacked array:
    // its bit_select arm keeps an array_expr)
    static const slang::ast::Symbol* selBase553(const Expression& e0, const SubroutineSymbol& sub,
                                                bool read = false) {
        auto& e = stripImplicitConv(e0);
        const Expression* b = nullptr;
        // a bit-select READ is reduceBitSelect's sized one-bit constant
        // (golden F f12 `return t[5]`: 1'b1, already ours)
        if (e.kind == ExpressionKind::ElementSelect && !read)
            b = &stripImplicitConv(e.as<slang::ast::ElementSelectExpression>().value());
        else if (e.kind == ExpressionKind::RangeSelect)
            b = &stripImplicitConv(e.as<slang::ast::RangeSelectExpression>().value());
        if (!b || b->kind != ExpressionKind::NamedValue)
            return nullptr;
        auto& bs = b->as<slang::ast::NamedValueExpression>().symbol;
        if (!isLocalOf(bs, sub) && &bs != (const slang::ast::Symbol*)sub.returnValVar)
            return nullptr;
        auto& t = bs.as<slang::ast::ValueSymbol>().getType();
        if (!t.isIntegral() || t.getBitWidth() > 64)
            return nullptr;
        return &bs;
    }
    static bool shadowOn() {
        static const bool on = fixOn(497, "R11V497_SHADOW_OFF");
        return on;
    }
    bool shadowed(const Frame& f, const slang::ast::Symbol* lhs) const {
        return shadowOn() && lhs &&
               lhs != (const slang::ast::Symbol*)f.sub->returnValVar &&
               f.shadow.count(lhs->name);
    }
    // whose declared type the reduced right-hand side carries before the
    // store: a literal its stamp, a local read the local's stored object, a
    // direct call its returned object; null for a freshly reduced constant
    const slang::ast::Symbol* rhsOwner(Frame& f, const Expression& rhs0) {
        auto& rhs = stripImplicitConv(rhs0);
        if (rhs.kind == ExpressionKind::NamedValue) {
            auto it = f.own.find(&rhs.as<slang::ast::NamedValueExpression>().symbol);
            return it == f.own.end() ? nullptr : it->second;
        }
        if (rhs.kind == ExpressionKind::Call) {
            auto it = retOwner.find(&rhs.as<CallExpression>());
            return it == retOwner.end() ? nullptr : it->second;
        }
        return nullptr;
    }

    static bool lit(const Expression& e0, bool& known) {
        auto& e = stripImplicitConv(e0);
        if (e.kind == ExpressionKind::IntegerLiteral) {
            known = !e.as<slang::ast::IntegerLiteral>().getValue().hasUnknown();
            // verifier fix R11V497_WIDELIT_OFF — get_value refuses a based
            // constant wider than 64 bits (ExprEval.cpp get_value: vpiSize >
            // 64 -> invalid), so setValueInInstance takes its untyped arm
            // (golden v11u497 k50 `t = 100'hF_..._0001` stays bare).
            static const bool wide497 = fixOn(497, "R11V497_WIDELIT_OFF");
            if (wide497 && e.as<slang::ast::IntegerLiteral>().getValue().getBitWidth() > 64)
                known = false;
            return true;
        }
        if (e.kind == ExpressionKind::UnbasedUnsizedIntegerLiteral) {
            auto v = e.as<slang::ast::UnbasedUnsizedIntegerLiteral>().getLiteralValue();
            known = !v.isUnknown();
            return true;
        }
        // a string literal is stored and stamped too (golden d05, d06)
        if (e.kind == ExpressionKind::StringLiteral) {
            known = true;
            return true;
        }
        return false;
    }

    // Every local the expression reads holds a value in this frame (slang's
    // own read of an absent local reports a diagnostic; never ask it to).
    bool allSet(Frame& f, const Expression& e) {
        bool ok = true;
        e.visit(makeVisitor([&](auto& v, const slang::ast::NamedValueExpression& nv) {
            if (isLocalOf(nv.symbol, *f.sub) &&
                !f.ctx->findLocal(&nv.symbol.as<slang::ast::ValueSymbol>()))
                ok = false;
            v.visitDefault(nv);
        }));
        return ok;
    }
    // Every call into slang's evaluator on a frame of this emulator goes
    // through here.  slang requires a temporary for EVERY formal of the
    // subroutine a frame was pushed for: a diagnostic raised during the
    // evaluation (a `new`, a non-constant call) prints the call with its
    // arguments, and reportFrame (third_party/slang/source/ast/EvalContext.cpp)
    // dereferences `frame.temporaries.find(arg)` behind an assert that a
    // release build compiles out.  This emulator keeps a formal ABSENT while
    // its value is not known (absence is its "not set" state: allSet, assign,
    // runCall), so that read was of the map's end: undefined behaviour, which
    // one toolchain survived and another turned into `std::visit: variant is
    // valueless` or a crash (tests/probe/r11u296repro/cases/CI/ci01, ci03,
    // ci04, ci13, ci14).  For the time of the call each absent formal holds an
    // unset value, and is absent again afterwards: an unset value reads as a
    // failed evaluation, exactly as the absent one did.
    slang::ConstantValue slangEval(Frame& f, const Expression& e) {
        std::vector<const slang::ast::ValueSymbol*> unset;
        for (auto* fa : f.sub->getArguments())
            if (!f.ctx->findLocal(fa)) {
                *f.ctx->createLocal(fa) = slang::ConstantValue();
                unset.push_back(fa);
            }
        slang::ConstantValue cv = e.eval(*f.ctx);
        for (auto* fa : unset)
            f.ctx->deleteLocal(fa);
        return cv;
    }
    std::optional<slang::ConstantValue> eval(Frame& f, const Expression& e,
                                             bool params = false) {
        if (!pureExpr(e, *f.sub, params) || !allSet(f, e) || !reads559(f, e))
            return std::nullopt;
        slang::ConstantValue cv = slangEval(f, e);
        if (!cv || !cv.isInteger() || cv.integer().hasUnknown())
            return std::nullopt;
        return cv;
    }
    // § paramRootCondReads575 (r11u575, R11U575_CONDPARAM_OFF) — A CONDITION
    // OF A CALL RUN FROM A PARAMETER INITIALIZER, A DECLARED RANGE OR A
    // GENERATE HEADER READS PARAMETERS.  Surelog runs such a call through
    // CompileHelper::EvalFunc (third_party/Surelog/src/DesignCompile/
    // EvalFunc.cpp:48-85; CompileExpression.cpp:4251, Reduce::Yes) whose
    // getValue functor reads the instance; evalStmt reduces every condition
    // with reduceExpr (third_party/Surelog/third_party/UHDM/templates/
    // ExprEval.cpp: case :8099-8104, if :8142-8147 through reduceStmtExpr
    // :8045, repeat :8192-8200, for :8234-8244, while :8291-8298, do-while
    // :8321-8343), whose ref_obj arm takes getValue (:6527), which walks
    // evalFunc's scope (its param_assigns are cloned from the caller
    // m_exprEvalPlaceHolder, emptied at EvalFunc.cpp:74-81) and ends at that
    // functor (:495-497).  So a module parameter, a module localparam, an
    // overridden parameter (the instance's value: golden x01 x03), a package
    // parameter, an interface parameter and a package function's own package
    // parameter all hold their value in a for stop condition, a while, a
    // do-while, a repeat count, an `if` and a `case` expression, and the run
    // goes on: golden tests/probe/r11u575repro/cases PM PK PI pm_* / pk_* /
    // pi_* (the fold binds the function local's typespec, § typedParamFoldTs519)
    // and X x1p x1r x1g (a literal stored after the condition is stamped, in
    // a parameter, range and generate-header call).  A continuous
    // assignment's call is not run this way: an operation over a module or
    // interface parameter, or over a package function's own unqualified
    // package parameter, stops it (r11u497 d01 d03 d11 d12 c08; this grid's
    // CM / CI / CK fs wh dw if tn fp cells and x1c: golden keeps the call,
    // nothing after the condition stamped), and those runs keep params off.
    // (In that context golden still runs past a bare parameter as a repeat
    // count or case expression, and past a package-qualified `p::K` in any
    // condition: CM rp cs and *_pp, CK *_xp; a residue of the 497 replay,
    // not this law.)  The split is a rule of time (v11u575): a continuous
    // assignment's call is reduced in UhdmWriter::writeCont_assign
    // (third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2261, through
    // CompileHelper::reduceExpr), after writeModule / writePackage have set
    // the function's Instance() and that instance's Parameters()
    // (UhdmWriter.cpp:1493-1516, 1254-1277); evalFunc copies them into its
    // scope (ExprEval.cpp:8389-8393), so getValue finds the DEFINITION's
    // `parameter` object before the functor; get_uvalue rejects a parameter
    // (ExprEval.cpp:2267-2282: an operation stops), get_value reads its
    // declared value (:2168-2170: a bare repeat / case reads the definition
    // literal), and `p::K` misses that scope and reaches the functor.  A
    // parameter initializer, range or generate header is reduced during
    // elaboration, before Instance() is set, so the functor reads the
    // instance.
    static bool condParamOn575() {
        static const bool on = lawOn(575, "R11U575_CONDPARAM_OFF");
        return on;
    }
    bool condParams575() const { return paramRoot521 && !condSkip575 && condParamOn575(); }
    std::optional<slang::ConstantValue> evalCond521(Frame& f, const Expression& e) {
        enums521 = enumCondOn521();
        auto v = eval(f, e, condParams575());
        enums521 = false;
        return v;
    }
    static int64_t sval(const slang::ConstantValue& cv) {
        auto& iv = cv.integer();
        if (auto v = iv.as<int64_t>())
            return *v;
        return iv.isNegative() ? -1 : 1;
    }

    // Nested calls of an expression, in visit order, each run with the
    // actual values this frame can read — the ones reduceExpr reaches from
    // the statement's root through operators it reduces (§
    // evalFuncOpReduceGate195, XOR included since v1.88: golden E e03/e12,
    // c11).  `root` is the statement's own expression (the assignment).
    void nestedCalls(Frame& f, const Expression& e, const Expression* root = nullptr) {
        std::set<const slang::ast::Symbol*> assigned;
        for (auto& kv : f.own)
            assigned.insert(kv.first);
        for (auto* fa : f.sub->getArguments())
            assigned.insert(fa);
        const Expression& r = root ? *root : e;
        bool failed = false;
        e.visit(makeVisitor([&](auto& v, const CallExpression& ce) {
            v.visitDefault(ce);
            ranOk710.erase(&ce);
            if (failed)
                return;
            if (auto* sp = std::get_if<const SubroutineSymbol*>(&ce.subroutine))
                if (*sp && !ce.isSystemCall() &&
                    evalOpPathOk195(r, ce, assigned, false, true)) {
                    const bool fl = runCall(ce, &f);
                    // § storeCallValued710: the calls of this run that
                    // returned a value
                    if (!fl)
                        ranOk710.insert(&ce);
                    failed = fl && callFailOn();
                }
        }));
        if (failed)
            f.invalid = true;
    }

    // § evalFuncPatElemTs537 (r11u537, R11U537_PATELEM_OFF) — A SELECT OF A
    // LOCAL THAT HOLDS AN ASSIGNMENT PATTERN HANDS BACK THE PATTERN'S OWN
    // OPERAND.  ExprEval::setValueInInstance stores the reduced right-hand
    // side of `int a [2] = '{0, 1}` (an assignment-pattern operation) under
    // `a`, and evalFunc's set-args loop does the same for a pattern actual of
    // a formal; reduceExpr's bit_select arm of a name whose value is a
    // vpiAssignmentPatternOp returns the operand at the index itself (no
    // copy), so `return a[1]` stores that very literal under the function's
    // name and the stamp (ExprEval.cpp:7882-7896) types it with the return
    // typespec.  Golden grid tools/probe/r11u537repro/cases/D; Surelog
    // ArrayVarName, uhdm2rtlil PatternInFunction, PatternAsFunctionArgument.
    // Only a fixed-size unpacked local declared `[N]` (or `[0:N-1]`), a
    // constant index, an operand that is a literal.
    static bool patElemOn537() {
        static const bool on = lawOn(537, "R11U537_PATELEM_OFF");
        return on;
    }
    // § evalFuncTernArmCallsTs537 (r11u537, R11U537_TERNARMCALLS_OFF) — A
    // `?:` WHOSE CONDITION REDUCES RUNS ONLY ITS TAKEN ARM'S CALLS.
    // reduceExpr's vpiConditionOp arm (third_party/Surelog/third_party/UHDM/
    // templates/ExprEval.cpp:5150-5165) reduces the condition and then only
    // the selected operand, so the calls of that arm are evaluated (and a
    // recursion `g = i == 0 ? 1 : Y * g(i - 1)` runs down to the literal arm,
    // which § ternArmEncKeeps533 stamps), while the reachability walk of §
    // evalFuncOpReduceGate195 never enters a `?:` arm.  Golden grid
    // tools/probe/r11u537repro/cases/T t01; uhdm2rtlil package_task_func.  A
    // condition with a call, or one this replay cannot read, abstains.
    static bool ternArmOn537() {
        static const bool on = lawOn(537, "R11U537_TERNARMCALLS_OFF");
        return on;
    }
    // set while a § evalFuncPatElemTs537 stamp is written (the stamp lambda
    // records its key: the literal is a pattern operand, not an Rhs)
    bool mark537 = false;
    const Expression* pick537(Frame& f, const Expression& rhs0) {
        auto& rhs = stripImplicitConv(rhs0);
        if (rhs.kind == ExpressionKind::ElementSelect && patElemOn537()) {
            auto& es = rhs.as<slang::ast::ElementSelectExpression>();
            auto& b = stripImplicitConv(es.value());
            if (b.kind != ExpressionKind::NamedValue)
                return nullptr;
            auto& bs = b.as<slang::ast::NamedValueExpression>().symbol;
            auto it = f.pat537.find(&bs);
            if (it == f.pat537.end())
                return nullptr;
            auto& ct = bs.as<slang::ast::ValueSymbol>().getType().getCanonicalType();
            if (ct.kind != SymbolKind::FixedSizeUnpackedArrayType)
                return nullptr;
            auto r = ct.as<slang::ast::FixedSizeUnpackedArrayType>().range;
            if (r.left != 0 || r.right < r.left)
                return nullptr;
            auto iv = eval(f, es.selector());
            if (!iv)
                return nullptr;
            int64_t ix = sval(*iv);
            auto els = it->second->as<slang::ast::SimpleAssignmentPatternExpression>().elements();
            if (ix < 0 || (size_t)ix >= els.size() || (int64_t)els.size() != (int64_t)r.width())
                return nullptr;
            return els[(size_t)ix];
        }
        return nullptr;
    }

    void assign(Frame& f, const slang::ast::Symbol* lhsSym, const Expression& rhs,
                const slang::ast::AssignmentExpression* ae) {
        // § evalFuncTernArmCallsTs537: a `?:` whose call-free condition reads
        // reduces only its taken arm, and that arm's calls are run (a
        // recursion `Y * g(i - 1)` runs down to its literal arm)
        const Expression* tarm537 = nullptr;
        if (lhsSym && ternArmOn537() && !(ae && ae->isCompound())) {
            auto& sr = stripImplicitConv(rhs);
            if (sr.kind == ExpressionKind::ConditionalOp) {
                auto& ce = sr.as<slang::ast::ConditionalExpression>();
                if (ce.conditions.size() == 1 && !ce.conditions[0].pattern) {
                    bool call = false;
                    ce.conditions[0].expr->visit(makeVisitor(
                        [&](auto& v, const CallExpression& c) {
                            call = true;
                            v.visitDefault(c);
                        }));
                    if (!call)
                        if (auto cv = evalCond521(f, *ce.conditions[0].expr))
                            tarm537 = sval(*cv) != 0 ? &ce.left() : &ce.right();
                }
            }
        }
        // § varSelWriteClobbers559: whether the function's value is stored
        // by a reduction whose result does not depend on operand widths
        if (clobber559 && lhsSym == (const slang::ast::Symbol*)f.sub->returnValVar) {
            using BO = slang::ast::BinaryOperator;
            auto& r = stripImplicitConv(rhs);
            f.retFresh559 = false;
            if (r.kind == ExpressionKind::BinaryOp && !(ae && ae->isCompound())) {
                auto op = r.as<slang::ast::BinaryExpression>().op;
                f.retFresh559 = op == BO::BinaryXor || op == BO::BinaryOr ||
                                op == BO::BinaryAnd || op == BO::Add ||
                                op == BO::Subtract || op == BO::Multiply;
            }
        }
        if (tarm537)
            nestedCalls(f, *tarm537, tarm537);
        else
            nestedCalls(f, rhs, ae && !ae->isCompound() ? (const Expression*)ae : nullptr);
        if (f.invalid)
            return;
        // § evalFuncUnvaluedOpStops702 (r11u702) — evalStmt reduces a
        // store's right side with the run's own invalidValue flag
        // (UHDM templates/ExprEval.cpp:8555-8563): most operator arms read
        // their operands with get_value(invalidValue, ..) (bitwise, logical,
        // comparison, shift, `-`, `*`, `/`, `%`, unary `~ ! - |`, `?:`'s
        // condition), so an operand that reads a local or formal holding no
        // value sets the flag and evalFunc runs nothing after the store: no
        // later literal is stamped.  Binary `+` reads its operands with a
        // flag of its own (:4838-4880), and a concatenation, a replication,
        // a unary `+`, a bare name and a select do not set it, so the run
        // goes on unless an operand below them is such an operation.  Golden
        // grid tools/probe/r11u702repro/cases/R: stop r01 r03 r04 r06-r10
        // r12 r13 r16-r26 r28 r30 r31 r32 r36; go on r02 r05 r11 r14 r15
        // r27 r29 r33 r34 r35 (uhdm2rtlil ibex_pmp: `logic access_fail =
        // mmwp | (priv_mode != PRIV_LVL_M) | ..` leaves `matched = 1'b0`
        // bare).  A compound assignment and a read of a non-local name
        // abstain, and so does a local the replay holds no value for (an
        // unpacked array staged element by element, a select write: Surelog
        // may hold its value, Surelog FuncLocalArrayElemFold, uhdm2rtlil
        // func_local_array): only an unvalued FORMAL (the call's argument
        // reads a signal: a net, a variable or a port of the instance) is
        // read as one; an actual the replay cannot value but that reads no
        // signal (a nested call over a parameter, `flip(flip(P))`:
        // tests/probe/v11u546repro E e10) abstains.  Switch
        // R11U702_UNVALUEDOPSTOP_OFF.
        {
            static const bool on702 = lawOn(702, "R11U702_UNVALUEDOPSTOP_OFF");
            if (on702 && !(ae && ae->isCompound())) {
                using BO = slang::ast::BinaryOperator;
                using UO = slang::ast::UnaryOperator;
                // § unvaluedOpPartSelValued702v (v11u702,
                // R11V702_PSELVALUED_OFF) — a PART-select (`u[3:0]`,
                // `u[0 +: 4]`) of an unvalued formal reads as a value under a
                // stopping operator: golden goes on after `u[3:0] | 4'h0`,
                // `u[7:4] == v[7:4]`, `~u[3:0]`, `u[3:0] - 4'h1`, `|u[3:0]`
                // (tests/probe/v11u702repro/cases/P p01-p09) where a BIT-select
                // or the bare name stops (p10 p11).  Wrapped in a
                // concatenation or an explicit cast it stops again (p12 p13),
                // and so does a conditional's condition (p14); `strict` reads
                // those places.
                static const bool psel702v = fixOn(702, "R11V702_PSELVALUED_OFF");
                std::function<bool(const Expression&, bool)> unsetFormal702 =
                    [&](const Expression& x, bool strict) -> bool {
                    bool hit = false;
                    x.visit(makeVisitor(
                        [&](auto& v, const slang::ast::NamedValueExpression& nv) {
                            if (nv.symbol.kind == SymbolKind::FormalArgument &&
                                f.sigArg702.count(&nv.symbol) &&
                                !f.ctx->findLocal(&nv.symbol.as<slang::ast::ValueSymbol>()))
                                hit = true;
                            v.visitDefault(nv);
                        },
                        [&](auto& v, const slang::ast::RangeSelectExpression& rs) {
                            if (psel702v && !strict)
                                return;
                            v.visitDefault(rs);
                        },
                        [&](auto& v, const slang::ast::ConcatenationExpression& c) {
                            if (psel702v && !strict) {
                                hit = hit || unsetFormal702(c, true);
                                return;
                            }
                            v.visitDefault(c);
                        },
                        [&](auto& v, const slang::ast::ConversionExpression& c) {
                            if (psel702v && !strict && !c.isImplicit()) {
                                hit = hit || unsetFormal702(c, true);
                                return;
                            }
                            v.visitDefault(c);
                        }));
                    return hit;
                };
                // § unvaluedCastInsideDecAdd702v (v11u702,
                // R11V702_CASTINSIDEDECADD_OFF) — three forms the law let go on
                // stop in golden: a size or type cast of an unvalued formal
                // (`8'(u)`, `W'(u)`, cases P p20 p21; a `signed'(u)` cast and
                // `$signed(u)` go on, p23), `inside` over one (`u inside
                // {8'd1}`, p24 against p25), and a binary `+` with a
                // decimal-based literal operand (`u + 8'd1`, `u + 'd1`,
                // `8'sd1 + u`: Surelog's add arm takes its signed path for a
                // DEC constant and its double read sets invalidValue, UHDM
                // templates/ExprEval.cpp:4838-4905; p26 against `u + 8'h1`
                // p27 and `u + 1` p28).  A local holding a DEC value as the
                // other operand (`u + k`, k = 8'd3) and a sum of part-selects
                // under such a `+` stop in golden too and abstain here
                // (tools/probe/v11u702repro/cases/R r01 r02).
                static const bool cid702v = fixOn(702, "R11V702_CASTINSIDEDECADD_OFF");
                auto decLit702 = [&](const Expression& e0) {
                    auto& e = stripImplicitConv(e0);
                    if (e.kind != ExpressionKind::IntegerLiteral || !e.syntax ||
                        e.syntax->kind != slang::syntax::SyntaxKind::IntegerVectorExpression)
                        return false;
                    auto b = e.syntax->as<slang::syntax::IntegerVectorExpressionSyntax>().base;
                    return b && b.numericFlags().base() == slang::LiteralBase::Decimal;
                };
                std::function<bool(const Expression&)> stops702 =
                    [&](const Expression& x0) -> bool {
                    auto& x = stripImplicitConv(x0);
                    switch (x.kind) {
                    case ExpressionKind::BinaryOp: {
                        auto& b = x.as<slang::ast::BinaryExpression>();
                        if (b.op == BO::Add) {
                            if (cid702v && ((decLit702(b.left()) && unsetFormal702(b.right(), false)) ||
                                            (decLit702(b.right()) && unsetFormal702(b.left(), false))))
                                return true;
                            return stops702(b.left()) || stops702(b.right());
                        }
                        return unsetFormal702(x, false);
                    }
                    case ExpressionKind::UnaryOp: {
                        auto& u = x.as<slang::ast::UnaryExpression>();
                        if (u.op == UO::Plus)
                            return stops702(u.operand());
                        return unsetFormal702(x, false);
                    }
                    case ExpressionKind::ConditionalOp: {
                        auto& c = x.as<slang::ast::ConditionalExpression>();
                        return c.conditions.size() == 1 && !c.conditions[0].pattern &&
                               unsetFormal702(*c.conditions[0].expr, true);
                    }
                    case ExpressionKind::Conversion: {
                        auto& c = x.as<slang::ast::ConversionExpression>();
                        return cid702v && !c.isImplicit() && c.syntax &&
                               c.syntax->kind == slang::syntax::SyntaxKind::CastExpression &&
                               unsetFormal702(c.operand(), false);
                    }
                    case ExpressionKind::Inside:
                        return cid702v &&
                               unsetFormal702(x.as<slang::ast::InsideExpression>().left(), false);
                    case ExpressionKind::Concatenation:
                        for (auto* o : x.as<slang::ast::ConcatenationExpression>().operands())
                            if (stops702(*o))
                                return true;
                        return false;
                    case ExpressionKind::Replication:
                        return stops702(x.as<slang::ast::ReplicationExpression>().concat());
                    default:
                        return false;
                    }
                };
                if (stops702(tarm537 ? *tarm537 : rhs)) {
                    lawTrace(702, "§ evalFuncUnvaluedOpStops702",
                             lhsSym ? std::string(lhsSym->name) : std::string("<ret>"));
                    f.invalid = true;
                    return;
                }
            }
        }
        // § evalFuncPatElemTs537: the pattern a fixed-size unpacked local now holds
        if (lhsSym && patElemOn537()) {
            auto& sr = stripImplicitConv(rhs);
            auto& lt = lhsSym->as<slang::ast::ValueSymbol>().getType().getCanonicalType();
            if (sr.kind == ExpressionKind::SimpleAssignmentPattern && !(ae && ae->isCompound()) &&
                lt.kind == SymbolKind::FixedSizeUnpackedArrayType)
                f.pat537[lhsSym] = &sr;
            else
                f.pat537.erase(lhsSym);
        }
        bool known = false;
        bool arith = ae && ae->isCompound() &&
                     (*ae->op == slang::ast::BinaryOperator::Add ||
                      *ae->op == slang::ast::BinaryOperator::Subtract ||
                      *ae->op == slang::ast::BinaryOperator::Multiply ||
                      *ae->op == slang::ast::BinaryOperator::Divide);
        const slang::ast::Symbol* owner = nullptr;
        // only a plain assignment: a declaration's own initializer (`int k =
        // 0` of a for-loop header, a local's `int t = 5`) has the declared
        // VARIABLE as its Lhs, whose typespec setValueInInstance falls back on
        // (uhdm2rtlil nested_func_loopvar_collision: the inner loop's `k = 0`
        // is stamped although the outer loop stored `k` first)
        const bool shd = ae && shadowed(f, lhsSym);
        // § ternArmEncKeeps533 (r11u533, R11U533_TERNARMENC_OFF), the stamp
        // half — v1.88's vpiConditionOp arm hands the SELECTED arm's constant
        // back verbatim (UHDM templates/ExprEval.cpp:5150-5200), so the
        // stored object is that arm's literal and setValueInInstance stamps
        // it like a bare `return <literal>` (golden r11u533 TE te01
        // `(value == 1) ? 1 : $clog2(value)` run with 1: the `1` carries
        // `ref_typespec (work@top.vbits)`; te02 both arms, one per call).
        // A condition the replay cannot read leaves the ternary whole.
        const Expression* rsel = &rhs;
        {
            static const bool on533 = lawOn(533, "R11U533_TERNARMENC_OFF");
            auto& tc = stripImplicitConv(rhs);
            if (on533 && !arith && tc.kind == ExpressionKind::ConditionalOp) {
                auto& co = tc.as<slang::ast::ConditionalExpression>();
                // a condition over names, literals and operators only: a
                // select, member, call or concatenation operand is what
                // Surelog's reduce may not resolve (golden r11u287 EV k05
                // `(a3[1] != 0) ? 1 : 0` keeps its arm unstamped)
                std::function<bool(const Expression&)> plain533 =
                    [&](const Expression& x0) -> bool {
                    auto& x = stripImplicitConv(x0);
                    switch (x.kind) {
                    case ExpressionKind::IntegerLiteral:
                    case ExpressionKind::NamedValue:
                        return true;
                    case ExpressionKind::UnaryOp:
                        return plain533(x.as<slang::ast::UnaryExpression>().operand());
                    case ExpressionKind::BinaryOp:
                        return plain533(x.as<slang::ast::BinaryExpression>().left()) &&
                               plain533(x.as<slang::ast::BinaryExpression>().right());
                    default:
                        return false;
                    }
                };
                if (co.conditions.size() == 1 && !co.conditions[0].pattern &&
                    plain533(*co.conditions[0].expr)) {
                    auto cv = evalCond521(f, *co.conditions[0].expr);
                    if (cv) {
                        rsel = sval(*cv) > 0 ? &co.left() : &co.right();
                        lawTrace(533, "§ ternArmEncKeeps533", "stamp arm");
                    }
                }
            }
        }
        const Expression* pk537 = lhsSym && !arith ? pick537(f, *rsel) : nullptr;
        // § evalFuncTernArmCallsTs537: an arm literal stored by an ASSIGNMENT
        // (`g = c ? 1 : ...`; § ternArmEncKeeps533 applies a `return`'s) is
        // applied where it stands
        mark537 = rsel != &rhs && ternArmOn537();
        // § qualReadStampsClone712 (r11u712, R11U712_QUALSTAMP_OFF; grid
        // tools/probe/r11u712repro/cases/y) — a QUALIFIED read of a package
        // parameter (`f = q::P;`) is, in the body, the clone of the
        // parameter's value Surelog's paPackage_scope arm substituted
        // (CompileExpression.cpp:3667-3707), without a typespec: reduceExpr
        // hands it back as itself and setValueInInstance stamps it like a
        // literal (golden y02 module function, y01 and the row's package
        // function in its elaborated listing: the body constant carries f's
        // `int`; the uncalled y03 none).  Only an unsized decimal
        // initializer (§ qualReadFoldTakesStoreTs712's measure).
        bool qual712 = false;
        // § qualStampSelLhsAbstains712v (v11u712, R11V712_SELLHS_OFF; grid
        // tools/probe/v11u712repro/cases/s) — a function a continuous
        // assignment with a SELECT left side calls (`assign a[0] = f();`,
        // `a[31:0]`, `a[i]` in a generate-for) abstains: golden then shares
        // the stamped body constant as that assignment's fold (and as the
        // fold of the function's other calls, u23), a sharing not modelled;
        // the stamp alone left s11, s13, s01-s04 and g05 further from golden
        // than the base.  Pair s11 / s12 (`a[0]` against `a`); a generate
        // scope is not the property (s09 / s10).
        const bool selLhs712v = selLhsSubs712v.count(f.sub->getSyntax()) > 0 &&
                                fixOn(712, "R11V712_SELLHS_OFF");
        if (lhsSym && !arith && !selLhs712v) {
            auto& q712 = stripImplicitConv(*rsel);
            if (q712.kind == ExpressionKind::NamedValue && q712.syntax &&
                q712.syntax->kind == slang::syntax::SyntaxKind::ScopedName &&
                q712.as<slang::ast::NamedValueExpression>().symbol.kind ==
                    SymbolKind::Parameter) {
                auto& ps712 = q712.as<slang::ast::NamedValueExpression>()
                                  .symbol.as<slang::ast::ParameterSymbol>();
                auto* in712 = ps712.getInitializer();
                auto* psc712 = ps712.getParentScope();
                if (in712 && psc712 && psc712->asSymbol().kind == SymbolKind::Package) {
                    auto& il712 = stripImplicitConv(*in712);
                    qual712 = il712.kind == ExpressionKind::IntegerLiteral && il712.syntax &&
                              il712.syntax->kind ==
                                  slang::syntax::SyntaxKind::IntegerLiteralExpression &&
                              lawOn(712, "R11U712_QUALSTAMP_OFF");
                }
            }
        }
        if (qual712) {
            lawTrace(712, "§ qualReadStampsClone712", std::string(lhsSym->name));
            owner = shd ? stamped(stripImplicitConv(*rsel))
                        : stamp(stripImplicitConv(*rsel), lhsSym,
                                lhsSym == (const slang::ast::Symbol*)f.sub->returnValVar ? 1 : 0);
        }
        else if (lhsSym && lit(*rsel, known) && known && !arith)
            owner = shd ? stamped(stripImplicitConv(*rsel))
                        : stamp(stripImplicitConv(*rsel), lhsSym,
                                lhsSym == (const slang::ast::Symbol*)f.sub->returnValVar ? 1 : 0);
        // § evalFuncPatElemTs537: the pattern operand handed back is a
        // literal, stamped where it stands
        else if (pk537 && lit(*pk537, known) && known) {
            mark537 = true;
            owner = shd ? stamped(stripImplicitConv(*pk537))
                        : stamp(stripImplicitConv(*pk537), lhsSym,
                                lhsSym == (const slang::ast::Symbol*)f.sub->returnValVar ? 1 : 0);
            mark537 = false;
        }
        else if (!arith)
            owner = rhsOwner(f, *rsel);
        mark537 = false;
        if (!lhsSym)
            return;
        // a shadowed name stores the constant untyped: the next store of it
        // is stamped by its own Lhs (R11V497_SHADOW_OFF)
        if (!owner && !shd)
            owner = lhsSym;
        auto* vs = &lhsSym->as<slang::ast::ValueSymbol>();
        std::optional<slang::ConstantValue> v;
        if (ae && arith) {
            if (f.ctx->findLocal(vs) && pureExpr(*ae, *f.sub, true) && allSet(f, *ae)) {
                slang::ConstantValue cv = slangEval(f, *ae);
                if (cv && cv.isInteger() && !cv.integer().hasUnknown())
                    v = cv;
            }
        }
        else {
            // § storeCallValued710: a call the run returned a value from
            callsRan710 = selWriteCallOn710();
            v = eval(f, rhs, true);
            callsRan710 = false;
        }
        if (v) {
            if (auto* p = f.ctx->findLocal(vs))
                *p = *v;
            else
                f.ctx->createLocal(vs, *v);
        }
        else if (f.ctx->findLocal(vs))
            f.ctx->deleteLocal(vs);
        // kept even when this replay cannot read the value: Surelog may, and
        // the fold law below only reads it where our own emission folded
        f.own[lhsSym] = owner;
        // § typedParamRetLitSize646 — what the store leaves in the variable:
        // the literal itself (setValueInInstance keeps reduceExpr's object,
        // a constant reduces to itself), or the object a bare read of a local
        // hands over; an arithmetic compound (`+= -= *= /=`) stores a copy
        // (UHDM #1162), every other right-hand side a new constant.
        if (retLitOn646()) {
            const Expression* l646 = nullptr;
            if (!arith) {
                auto& r646 = stripImplicitConv(*rsel);
                bool k646 = false;
                if (lit(r646, k646) && k646)
                    l646 = &r646;
                else if (r646.kind == ExpressionKind::NamedValue)
                    if (auto it = f.lit646.find(&r646.as<slang::ast::NamedValueExpression>().symbol);
                        it != f.lit646.end())
                        l646 = it->second;
            }
            if (l646)
                f.lit646[lhsSym] = l646;
            else
                f.lit646.erase(lhsSym);
        }
        // § evalFuncSelBinForm553: the stored object is BIN when the Rhs is a
        // select of a local, a bare read of a BIN-holding local, or a call
        // that returned one
        if (selBinOn553()) {
            // the BIN object keeps ITS OWN width wherever it is stored
            // (golden F f07: a 2-bit BIN under an 8-bit left side)
            auto& r553 = stripImplicitConv(*rsel);
            int bw = 0;
            if (!arith && !(ae && ae->isCompound())) {
                if (selBase553(r553, *f.sub, true))
                    bw = (int)r553.type->getBitWidth();
                else if (r553.kind == ExpressionKind::NamedValue) {
                    auto it = f.bin553.find(&r553.as<slang::ast::NamedValueExpression>().symbol);
                    bw = it == f.bin553.end() ? 0 : it->second;
                }
                else if (r553.kind == ExpressionKind::Call) {
                    auto it = retBin553.find(&r553.as<CallExpression>());
                    bw = it == retBin553.end() ? 0 : it->second;
                }
            }
            // § patStoreBinFold606 (r11u606, R11U606_PATBIN_OFF) — A CALL
            // WHOSE FUNCTION'S VALUE IS AN ASSIGNMENT PATTERN FOLDS TO THE BIN
            // CONSTANT THE PATTERN DENOTES.  evalFunc's return path
            // (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:
            // 8935-8952) finds the function's stored value still the pattern
            // operation (`f = '{a: x, b: y}`, `return '{...}`, or a local
            // holding one and returned bare) and folds it member by member
            // with foldPatternToConstant (:2779-2797): `BIN:<bits>` at the
            // return type's width, vpiBinaryConst.  The parameter takes it as
            // `<w>'b<bits>` and a continuous assignment as the bare bits, the
            // two writers of § paramFoldSelBin575 / § evalFuncSelBinForm553.
            // Golden tools/probe/r11u606repro/cases/SF sf01 sf05 sf06 sf09
            // sf12-sf17 sf19 sf24 (Surelog TypeParamPortBits, uhdm2rtlil
            // typeparam_port_bits_localparam); a concatenation Rhs (sf20)
            // is returned unfolded and abstains; a later member write (sf18)
            // drops the mark.
            // § patStoreBinFold606, verifier (v11u606, R11V606_TYPEDPAT_OFF):
            // a TYPED pattern `cfg_t'{...}` is not folded: golden returns the
            // pattern operation itself (tools/probe/v11u606repro
            // T/t01_typed_pattern_store against SF sf01, t02 against sf09,
            // t03 against sf15), so the store is not marked
            bool typed606v = false;
            if (r553.syntax &&
                r553.syntax->kind == slang::syntax::SyntaxKind::AssignmentPatternExpression &&
                r553.syntax->as<slang::syntax::AssignmentPatternExpressionSyntax>().type &&
                fixOn(606, "R11V606_TYPEDPAT_OFF"))
                typed606v = true;
            // § patStoreBinFold606, verifier (v11u606, R11V606_NOFOLD_OFF):
            // golden keeps the call (or the pattern operation) and folds
            // nothing when (1) the body reads or writes a member of the
            // stored variable anywhere (A/a09_pat_member_read against SF
            // sf01; a11, a20; the implementer's sf26 drop is the write case
            // after the store), (2) the pattern's type is a packed array of
            // multi-bit elements (A/k13b_packed_array_default against L1
            // k13_vector_default; k11, v11u544repro A/a20_func_ret), or (3)
            // a marked local is read into a variable of another type
            // (A/k22m_local_struct_to_vec_ret against L1 a05_local_pat_to_f;
            // k22): the store is not marked
            bool noFold606v = false;
            if (patBinOn606() && !typed606v && fixOn(606, "R11V606_NOFOLD_OFF")) {
                if (!f.memb606vDone) {
                    f.memb606vDone = true;
                    f.sub->getBody().visit(makeVisitor(
                        [&](auto& v, const slang::ast::MemberAccessExpression& x) {
                            auto& b = stripImplicitConv(x.value());
                            if (b.kind == ExpressionKind::NamedValue)
                                f.memb606v.insert(&b.as<slang::ast::NamedValueExpression>().symbol);
                            v.visitDefault(x);
                        }));
                }
                if (f.memb606v.count(lhsSym))
                    noFold606v = true;
                if (r553.type) {
                    auto& ct = r553.type->getCanonicalType();
                    if (ct.kind == SymbolKind::PackedArrayType &&
                        ct.as<slang::ast::PackedArrayType>().elementType.getBitWidth() > 1)
                        noFold606v = true;
                }
                // another type: not the MATCHING type (a packed union of the
                // local's struct is equivalent, not matching: landing x14
                // against its struct twin x14m, R11V606_NOFOLDMATCH_OFF keeps
                // the equivalence test)
                const auto& lt606v = lhsSym->as<slang::ast::ValueSymbol>().getType();
                if (r553.kind == ExpressionKind::NamedValue && r553.type &&
                    (fixOn(606, "R11V606_NOFOLDMATCH_OFF")
                         ? !lt606v.isMatching(*r553.type)
                         : !lt606v.isEquivalent(*r553.type))) {
                    noFold606v = true;
                    // the BIN width the local carries is the pattern mark's
                    // own: the read does not carry it either
                    if (f.pat606.count(&r553.as<slang::ast::NamedValueExpression>().symbol))
                        bw = 0;
                }
                if (noFold606v)
                    lawTrace(606, "§ patStoreBinFold606", "no fold " + std::string(lhsSym->name));
            }
            bool pat606 = false;
            if (!arith && !(ae && ae->isCompound()) && patBinOn606() && !typed606v &&
                !noFold606v) {
                if (bw == 0 && r553.type && r553.type->isIntegral() &&
                    (r553.kind == ExpressionKind::SimpleAssignmentPattern ||
                     r553.kind == ExpressionKind::StructuredAssignmentPattern ||
                     r553.kind == ExpressionKind::ReplicatedAssignmentPattern)) {
                    bw = (int)r553.type->getBitWidth();
                    pat606 = true;
                    lawTrace(606, "§ patStoreBinFold606", "store " + std::string(lhsSym->name));
                }
                else if (bw > 0 && r553.kind == ExpressionKind::NamedValue &&
                         f.pat606.count(&r553.as<slang::ast::NamedValueExpression>().symbol))
                    pat606 = true;
            }
            if (pat606 && bw > 0 && bw <= 64)
                f.pat606.insert(lhsSym);
            else
                f.pat606.erase(lhsSym);
            if (bw > 0 && bw <= 64)
                f.bin553[lhsSym] = bw;
            else
                f.bin553.erase(lhsSym);
        }
    }

    void exprStmt(Frame& f, const Expression& e0) {
        auto& e = stripImplicitConv(e0);
        if (e.kind == ExpressionKind::Assignment) {
            auto& ae = e.as<slang::ast::AssignmentExpression>();
            if (ae.isNonBlocking()) {
                f.invalid = true;
                return;
            }
            auto& l = stripImplicitConv(ae.left());
            const slang::ast::Symbol* ls = nullptr;
            if (l.kind == ExpressionKind::NamedValue &&
                isLocalOf(l.as<slang::ast::NamedValueExpression>().symbol, *f.sub))
                ls = &l.as<slang::ast::NamedValueExpression>().symbol;
            // § varSelWriteClobbers559: a tracked array is written the way
            // setValueInInstance stores it; a whole write is not modelled
            if (clobber559) {
                if (ls && arr559(l, *f.sub)) {
                    f.invalid = true;
                    return;
                }
                if (!ls && write559(f, ae))
                    return;
            }
            // § unvaluedSelectWriteKeepsCall571 (r11u571, R11U571_SELWRITE_OFF;
            // the fold half is in ModuleEmit.cpp, constCallFold) — a write to
            // ONE select of a plain name whose value reduces reads the
            // select's index, base or bounds with get_uvalue
            // (ExprEval.cpp:7490-7520, :7557-7590, :7623-7627); an index
            // that reads a name holding no value sets invalidValue, and
            // evalStmt runs nothing after it (ExprEval.cpp:8094-8096), so no
            // later literal is stamped (golden cases/SW sw04 `t[off] = 1'b1;
            // return 8'd5;`, sw08: the returned literal stays bare).
            if (!ls && !f.invalid && !ae.isCompound() &&
                lawOn(571, "R11U571_SELWRITE_OFF")) {
                auto& sel571 = l;
                const Expression* base571 = nullptr;
                const Expression* idx571[2] = {nullptr, nullptr};
                if (sel571.kind == ExpressionKind::ElementSelect) {
                    auto& es = sel571.as<slang::ast::ElementSelectExpression>();
                    base571 = &stripImplicitConv(es.value());
                    idx571[0] = &es.selector();
                }
                else if (sel571.kind == ExpressionKind::RangeSelect) {
                    auto& rs = sel571.as<slang::ast::RangeSelectExpression>();
                    base571 = &stripImplicitConv(rs.value());
                    idx571[0] = &rs.left();
                    idx571[1] = &rs.right();
                }
                // verifier fix R11V571_UNPACKED_OFF: an unpacked array's
                // element or slice write does not stop Surelog's run (the
                // fold half's note, ModuleEmit.cpp constCallFold)
                if (base571 && base571->kind == ExpressionKind::NamedValue &&
                    !(base571->type->isUnpackedArray() &&
                      fixOn(571, "R11V571_UNPACKED_OFF"))) {
                    bool unset571 = false;
                    for (auto* ix : idx571)
                        if (ix && !allSet(f, *ix))
                            unset571 = true;
                    if (unset571 && eval(f, ae.right(), true)) {
                        lawTrace(571, "§ unvaluedSelectWriteKeepsCall571",
                                 "emu stop " + std::string(base571->as<slang::ast::NamedValueExpression>()
                                                               .symbol.name));
                        f.invalid = true;
                        return;
                    }
                }
            }
            if (!ls) {
                // a select, member or concatenation Lhs: no stamp, the run
                // goes on, and the written name is no longer read here
                nestedCalls(f, ae.right());
                // § evalFuncVarSelLhs521 (r11u521, R11U521_VARSELLHS_OFF) — A
                // MULTI-INDEX SELECT Lhs STAMPS THE LITERAL WITH THE WHOLE
                // LOCAL'S TYPE.  Surelog compiles `st[i][j] = 1'b1` with a
                // var_select Lhs (VpiName = the local), which no arm of
                // ExprEval::setValueInInstance handles
                // (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:
                // indexed_part_select, part_select, bit_select :7609, hier_path
                // :7802), so it takes the plain-name `else` (:7814) and the
                // stamp (:7882-7896) attaches local_vars[name], the declared
                // type of the whole local (an array_typespec for `reg [3:0]
                // st[4]`).  A bit_select Lhs builds a fresh constant (packed)
                // or an array_expr (unpacked) and stamps nothing.  Golden grid
                // tools/probe/r11u521repro/cases/V v01 v04-v08 v10 v12; uhdm2rtlil
                // func_local_array.  Abstains on a local of a nested begin
                // block (v09 v11: golden leaves those bare).
                if (!f.invalid && !ae.isCompound() && lawOn(521, "R11U521_VARSELLHS_OFF")) {
                    const Expression* b = &stripImplicitConv(ae.left());
                    int depth = 0;
                    while (b->kind == ExpressionKind::ElementSelect) {
                        b = &stripImplicitConv(b->as<slang::ast::ElementSelectExpression>().value());
                        ++depth;
                    }
                    bool known = false;
                    // a local of the subroutine's own scope: a begin-block
                    // local stays bare (golden V v09 v11, r11u187 C c03,
                    // v11u187 C c11 c12)
                    if (depth >= 2 && b->kind == ExpressionKind::NamedValue &&
                        b->as<slang::ast::NamedValueExpression>().symbol.getParentScope() ==
                            (const slang::ast::Scope*)f.sub &&
                        lit(ae.right(), known) && known) {
                        auto* bs = &b->as<slang::ast::NamedValueExpression>().symbol;
                        if (!shadowed(f, bs)) {
                            stamp(stripImplicitConv(ae.right()), bs, 0);
                            lawTrace(521, "§ evalFuncVarSelLhs521", std::string(bs->name));
                        }
                    }
                }
                // § evalFuncSelBinForm553: a bit or part select Lhs over a
                // plain packed local rebuilds the whole local as a BIN
                // constant typed by the local's own declared type
                // The written local keeps its value: evalStmt goes on with
                // the rebuilt constant (golden F f10 f18: a nested
                // `outer(inner(2'b10))` folds and stamps outer's local), so
                // the write is run here rather than the local dropped.
                const slang::ast::Symbol* kept553 = nullptr;
                // § patStoreBinFold606: a select or member write to a local a
                // pattern store marked drops the mark (golden SF sf18: the
                // value is no longer the pattern; a select write is
                // § evalFuncSelBinForm553's own below)
                if (!f.pat606.empty()) {
                    ae.left().visit(makeVisitor(
                        [&](auto& v, const slang::ast::NamedValueExpression& nv) {
                            if (f.pat606.erase(&nv.symbol)) {
                                f.bin553.erase(&nv.symbol);
                                lawTrace(606, "§ patStoreBinFold606",
                                         "drop " + std::string(nv.symbol.name));
                            }
                            v.visitDefault(nv);
                        }));
                }
                // § typedParamRetLitSize646 — a select, member or
                // concatenation write changes the object a local holds: it
                // is no longer the body literal (golden v11u575 B b07:
                // `F = 0; F[2] = d[0];` hands back the BIN the write left)
                if (retLitOn646())
                    ae.left().visit(makeVisitor(
                        [&](auto& v, const slang::ast::NamedValueExpression& nv) {
                            f.lit646.erase(&nv.symbol);
                            v.visitDefault(nv);
                        }));
                // § compoundSelWriteGoesOn710: the written value of a compound
                // select write (`s[i] |= v`) is `v` (slang's right side is
                // `s[i] | v`)
                const Expression* rhs710 = &ae.right();
                if (ae.isCompound()) {
                    rhs710 = nullptr;
                    auto& b710 = stripImplicitConv(ae.right());
                    // § compoundBitSelOnly710v (v11u710, R11V710_COMPOUNDBITOP_OFF)
                    // — golden folds a compound select write to the LRM value
                    // only as a BIT select of a packed vector with `|=` `&=`
                    // `^=` (setValueInInstance's bit_select arm folds the old
                    // bit in for vpiBitOr/And/XorOp, ExprEval.cpp:8151-8159);
                    // a part or indexed part select writes `e` alone
                    // (`s[3:0] |= 4'd1` on 8'h0f folds to 8'h01), a shift or
                    // `%=` writes `e` alone, and `+=` `-=` `*=` `/=` fold the
                    // WHOLE variable (`s[7:4] += 3` on 8'h0f: s + 3 = 18,
                    // ExprEval.cpp:8211-8235): no value is claimed there
                    // (golden tests/probe/v11u710repro/cases V v_and_bit
                    // against tools/probe/v11u710repro/cases V v_and_part,
                    // v_add_bit, v_shl_bit; R2 c_mul_part, c_div_part)
                    bool bitOp710v = true;
                    if (fixOn(710, "R11V710_COMPOUNDBITOP_OFF")) {
                        using BO710 = slang::ast::BinaryOperator;
                        auto& l710 = stripImplicitConv(ae.left());
                        bitOp710v =
                            (*ae.op == BO710::BinaryAnd || *ae.op == BO710::BinaryOr ||
                             *ae.op == BO710::BinaryXor) &&
                            l710.kind == ExpressionKind::ElementSelect &&
                            stripImplicitConv(l710.as<slang::ast::ElementSelectExpression>().value())
                                    .kind == ExpressionKind::NamedValue &&
                            l710.as<slang::ast::ElementSelectExpression>().value().type->isPackedArray() &&
                            l710.as<slang::ast::ElementSelectExpression>().value().type
                                ->getArrayElementType()->isScalar();
                    }
                    if (compoundSelOn710() && bitOp710v && b710.kind == ExpressionKind::BinaryOp)
                        rhs710 = &b710.as<slang::ast::BinaryExpression>().right();
                }
                if (!f.invalid && selBinOn553()) {
                    if (auto* bs = selBase553(ae.left(), *f.sub)) {
                        // § shadowSelWriteValued710 (r11u710,
                        // R11U710_SHADOWSELVAL_OFF) — A SELECT WRITE OF A
                        // SHADOWED LOCAL STORES A VALUE.  evalFunc seeds the
                        // callee's names from the caller's stored ones (see
                        // Frame::shadow): setValueInInstance's bit_select arm
                        // finds that param_assign and writes into it, so the
                        // local holds a value and `return res` hands one back;
                        // the call is not a failed one and the caller's run
                        // goes on (golden cases/H h01: `res[0] = 1` in g,
                        // called by an f that stored `res` first, folds; the
                        // value starts from the CALLER's `res`, 4'b1010 ->
                        // 1, not IEEE 1800-2017's x).  This replay keeps the
                        // value only where every bit is written (unwritten
                        // bits stay x: h01 abstains), stamps nothing and
                        // claims no BIN form for it, as before.
                        const bool shd710 = shadowed(f, bs);
                        if (rhs710 && (!shd710 || shadowSelOn710())) {
                            if (!shd710) {
                            f.bin553[bs] = (int)bs->as<slang::ast::ValueSymbol>()
                                               .getType().getBitWidth();
                            f.own[bs] = bs;
                            lawTrace(553, "§ evalFuncSelBinForm553", "write " + std::string(bs->name));
                            }
                            else {
                                f.bin553.erase(bs);
                                lawTrace(710, "§ shadowSelWriteValued710", std::string(bs->name));
                            }
                            auto* vs = &bs->as<slang::ast::ValueSymbol>();
                            // § compoundSelWriteGoesOn710: a compound write
                            // reads the local; one that holds no value
                            // abstains (golden s14 reads it as 0, IEEE
                            // 1800-2017 6.8 gives x)
                            const bool had710 = f.ctx->findLocal(vs) != nullptr;
                            if (!f.ctx->findLocal(vs))
                                f.ctx->createLocal(vs, vs->getType().getDefaultValue());
                            auto& sel = stripImplicitConv(ae.left());
                            const Expression* idx[2] = {nullptr, nullptr};
                            if (sel.kind == ExpressionKind::ElementSelect)
                                idx[0] = &sel.as<slang::ast::ElementSelectExpression>().selector();
                            else {
                                idx[0] = &sel.as<slang::ast::RangeSelectExpression>().left();
                                idx[1] = &sel.as<slang::ast::RangeSelectExpression>().right();
                            }
                            callsRan710 = selWriteCallOn710();
                            bool ok = pureExpr(*rhs710, *f.sub, true) && allSet(f, *rhs710);
                            callsRan710 = false;
                            for (auto* ix : idx)
                                if (ix && !(pureExpr(*ix, *f.sub, true) && allSet(f, *ix)))
                                    ok = false;
                            if (ae.isCompound() && !had710)
                                ok = false;
                            slang::ConstantValue cv;
                            if (ok)
                                cv = slangEval(f, ae);
                            // kept with its unwritten bits unknown, as
                            // setValueInInstance fills them with `x`
                            auto* now = f.ctx->findLocal(vs);
                            if (cv && now && now->isInteger())
                                kept553 = bs;
                        }
                        else
                            f.bin553.erase(bs);
                    }
                }
                // § selLhsRootWrite559 (r11u559, R11U559_SELROOT_OFF) — a
                // select or member Lhs writes its ROOT name only:
                // setValueInInstance stores under `lhsname`, the select's
                // VpiName (ExprEval.cpp:7314-7325; the bit_select arm of an
                // unpacked local, :6932-6968 per element), and its indices
                // are reads. Dropping the index names too (`st[i] = ...`
                // forgot `i`) stopped the run at the loop's next condition,
                // so the returned constant lost its typespec (golden grid
                // tools/probe/r11u559repro/cases/V v03: `ref_typespec` to the
                // return type's clone). A concatenation Lhs keeps the old rule.
                // Only a write this replay can value is claimed: the
                // right-hand side and every index known (a select of an
                // unvalued formal, `c[x] = state[x][0] ^ ...`, leaves
                // invalidValue set and the run stops: uhdm2rtlil
                // func_table_index_var_select, func_plane_bitsel stamp nothing
                // past it); otherwise the old rule stands.
                const slang::ast::Symbol* root559 = nullptr;
                // § storeCallValued710 / § compoundSelWriteGoesOn710: a
                // valued call operand, and the right side of a compound write
                callsRan710 = selWriteCallOn710();
                const bool val710 = !f.invalid && rhs710 && eval(f, *rhs710, true).has_value();
                callsRan710 = false;
                if (lawOn(559, "R11U559_SELROOT_OFF") && !f.invalid && val710) {
                    const Expression* r = &stripImplicitConv(ae.left());
                    bool known = true;
                    // § paramRootSelIndexReadsParams729 (r11u729,
                    // R11U729_SELIDXPARAM_OFF) — AN INDEX OF A SELECT WRITE
                    // IN A CALL RUN FROM A PARAMETER INITIALIZER READS
                    // PARAMETERS.  setValueInInstance reduces the index with
                    // reduceExpr, whose ref_obj arm reaches the same getValue
                    // functor § paramRootCondReads575 reads for a condition:
                    // `ret[IdMap[i][0]] = IdMap[i][1]` writes its element and
                    // the run goes on (the index names stay set), so the
                    // parameter folds to the BIN form the select write left
                    // (golden tests/probe/r11u729repro/cases G g01 against
                    // g02, the index a literal; this pass's README).
                    static const bool selIdx729 = lawOn(729, "R11U729_SELIDXPARAM_OFF");
                    const bool ip729 = selIdx729 && condParams575();
                    while (known) {
                        if (r->kind == ExpressionKind::ElementSelect) {
                            auto& es = r->as<slang::ast::ElementSelectExpression>();
                            known = eval(f, es.selector(), ip729).has_value();
                            if (ip729 && known && !eval(f, es.selector()).has_value())
                                lawTrace(729, "§ paramRootSelIndexReadsParams729", "index");
                            r = &stripImplicitConv(es.value());
                        }
                        else if (r->kind == ExpressionKind::RangeSelect) {
                            auto& rs = r->as<slang::ast::RangeSelectExpression>();
                            // a part select abstains (Surelog suite
                            // Func128Bits `r[i * W +: W] = v`: golden's
                            // return copy leaves its range names empty, a
                            // form not written here)
                            known = eval(f, rs.left()).has_value() &&
                                    eval(f, rs.right()).has_value();
                            r = &stripImplicitConv(rs.value());
                        }
                        else if (r->kind == ExpressionKind::MemberAccess)
                            r = &stripImplicitConv(
                                r->as<slang::ast::MemberAccessExpression>().value());
                        else
                            break;
                    }
                    if (known && r != &stripImplicitConv(ae.left()) &&
                        r->kind == ExpressionKind::NamedValue)
                        root559 = &r->as<slang::ast::NamedValueExpression>().symbol;
                }
                ae.left().visit(makeVisitor(
                    [&](auto& v, const slang::ast::NamedValueExpression& nv) {
                        if (&nv.symbol == kept553 || (root559 && &nv.symbol != root559)) {
                            v.visitDefault(nv);
                            return;
                        }
                        if (auto* p = f.ctx->findLocal(&nv.symbol.as<slang::ast::ValueSymbol>()))
                            (void)p, f.ctx->deleteLocal(&nv.symbol.as<slang::ast::ValueSymbol>());
                        v.visitDefault(nv);
                    }));
                return;
            }
            // slang writes `t op= v` as `t = t op v` (the left operand an
            // lvalue reference); Surelog's Rhs is `v` alone
            const Expression* rv = &ae.right();
            if (ae.isCompound()) {
                auto& b = stripImplicitConv(ae.right());
                if (b.kind != ExpressionKind::BinaryOp) {
                    f.invalid = true;
                    return;
                }
                rv = &b.as<slang::ast::BinaryExpression>().right();
            }
            assign(f, ls, *rv, &ae);
            return;
        }
        if (e.kind == ExpressionKind::UnaryOp) {
            auto op = e.as<slang::ast::UnaryExpression>().op;
            using UO = slang::ast::UnaryOperator;
            if (op == UO::Preincrement || op == UO::Predecrement ||
                op == UO::Postincrement || op == UO::Postdecrement) {
                auto& operand = stripImplicitConv(e.as<slang::ast::UnaryExpression>().operand());
                if (operand.kind == ExpressionKind::NamedValue) {
                    auto* vs = &operand.as<slang::ast::NamedValueExpression>().symbol
                                    .as<slang::ast::ValueSymbol>();
                    bool ok = f.ctx->findLocal(vs) && pureExpr(e, *f.sub) && allSet(f, e);
                    slang::ConstantValue cv;
                    if (ok)
                        cv = slangEval(f, e);
                    if (!ok || !cv) {
                        if (f.ctx->findLocal(vs))
                            f.ctx->deleteLocal(vs);
                    }
                    // reduceExpr's ++/-- stores a fresh, untyped constant: the
                    // next store of it is stamped by its own Lhs (golden
                    // PackageBind `for (result = 0; ..; result++)` then
                    // `return result` folds with the RETURN typespec)
                    f.own[&operand.as<slang::ast::NamedValueExpression>().symbol] = nullptr;
                    // § typedParamRetLitSize646 — no longer the literal
                    f.lit646.erase(&operand.as<slang::ast::NamedValueExpression>().symbol);
                    return;
                }
            }
        }
        f.invalid = true;   // a call, a system task, anything else
    }

    void stmt(Frame& f, const slang::ast::Statement& st) {
        using SK = slang::ast::StatementKind;
        if (f.invalid || f.ret || f.brk || f.cont)
            return;
        if (tick()) {
            f.invalid = true;
            return;
        }
        switch (st.kind) {
        case SK::List:
            for (auto* it : st.as<slang::ast::StatementList>().list) {
                stmt(f, *it);
                if (f.invalid || f.ret || f.brk || f.cont)
                    return;
            }
            return;
        case SK::Block: {
            auto& b = st.as<slang::ast::BlockStatement>();
            if (b.blockKind != slang::ast::StatementBlockKind::Sequential) {
                f.invalid = true;
                return;
            }
            stmt(f, b.body);
            return;
        }
        case SK::Empty:
            return;
        case SK::VariableDeclaration: {
            auto& vs = st.as<slang::ast::VariableDeclStatement>().symbol;
            // § varSelWriteClobbers559: an array initializer is not modelled
            if (clobber559 && vs.getInitializer() &&
                vs.getType().getCanonicalType().kind == SymbolKind::FixedSizeUnpackedArrayType) {
                f.invalid = true;
                return;
            }
            if (f.ctx->findLocal(&vs))
                f.ctx->deleteLocal(&vs);
            if (auto* init = vs.getInitializer())
                assign(f, &vs, *init, nullptr);
            return;
        }
        case SK::ExpressionStatement:
            exprStmt(f, st.as<slang::ast::ExpressionStatement>().expr);
            return;
        case SK::Return: {
            auto& rs = st.as<slang::ast::ReturnStatement>();
            if (rs.expr && f.sub->returnValVar)
                assign(f, f.sub->returnValVar, *rs.expr, nullptr);
            f.ret = true;
            return;
        }
        case SK::Conditional: {
            auto& cs = st.as<slang::ast::ConditionalStatement>();
            if (cs.conditions.size() != 1 || cs.conditions[0].pattern) {
                f.invalid = true;
                return;
            }
            nestedCalls(f, *cs.conditions[0].expr);
            if (f.invalid)
                return;
            auto v = evalCond521(f, *cs.conditions[0].expr);
            // a BARE parameter name reads the definition's own literal
            // (golden d02, d10: `if (PD)` takes PD's declared arm even under
            // an override); any operation over a parameter stops the run
            // (d01, d03, d11, d12, c08)
            auto& c0 = stripImplicitConv(*cs.conditions[0].expr);
            if (!v && c0.kind == ExpressionKind::NamedValue &&
                c0.as<slang::ast::NamedValueExpression>().symbol.kind == SymbolKind::Parameter &&
                defParam) {
                uint64_t pv = 0;
                if (defParam(c0.as<slang::ast::NamedValueExpression>().symbol, pv)) {
                    if ((int64_t)pv > 0)
                        stmt(f, cs.ifTrue);
                    else if (cs.ifFalse)
                        stmt(f, *cs.ifFalse);
                    return;
                }
            }
            if (!v) {
                f.invalid = true;
                return;
            }
            if (sval(*v) > 0)
                stmt(f, cs.ifTrue);
            else if (cs.ifFalse)
                stmt(f, *cs.ifFalse);
            return;
        }
        case SK::Case: {
            auto& cs = st.as<slang::ast::CaseStatement>();
            if (cs.condition != slang::ast::CaseStatementCondition::Normal) {
                f.invalid = true;
                return;
            }
            // § evalFuncEnumCond521 (r11u521, R11U521_ENUMCOND_OFF) — AN ENUM
            // VALUE IN A CONDITION OR CASE, A BARE PARAMETER AS A CASE ITEM,
            // HOLD THEIR VALUES.  evalStmt's case arm reduces the condition
            // and each item with reduceExpr (third_party/Surelog/third_party/
            // UHDM/templates/ExprEval.cpp:8085-8108), which reads an enum
            // constant and a parameter through getValue; an `if` condition is
            // reduced the same way.  Golden tools/probe/r11u521repro/cases/F
            // f01 f05-f07 (`B: return 2;` stamped with the return type), f02
            // (package localparam items), f03 (`if (g == B)`), f04; Surelog
            // FuncCase, uhdm2rtlil const_func_case_chain.  An operation over a
            // parameter in an `if` still stops the run (r11u497 d01 d03).
            auto v = evalCond521(f, cs.expr);
            if (!v) {
                f.invalid = true;
                return;
            }
            for (auto& item : cs.items) {
                for (auto* ie : item.expressions) {
                    auto& sie = stripImplicitConv(*ie);
                    const bool bareParam =
                        enumCondOn521() && sie.kind == ExpressionKind::NamedValue &&
                        sie.as<slang::ast::NamedValueExpression>().symbol.kind ==
                            SymbolKind::Parameter;
                    auto iv = bareParam ? eval(f, *ie, true) : evalCond521(f, *ie);
                    if (!iv) {
                        f.invalid = true;
                        return;
                    }
                    if (sval(*iv) == sval(*v)) {
                        stmt(f, *item.stmt);
                        return;
                    }
                }
            }
            return;   // Surelog never runs `default` (ExprEval.cpp:8085-8108)
        }
        case SK::ForLoop: {
            auto& fl = st.as<slang::ast::ForLoopStatement>();
            for (auto* lv : fl.loopVars) {
                if (auto* init = lv->getInitializer())
                    assign(f, lv, *init, nullptr);
                if (f.invalid)
                    return;
            }
            for (auto* ie : fl.initializers) {
                exprStmt(f, *ie);
                if (f.invalid)
                    return;
            }
            for (;;) {
                if (fl.stopExpr) {
                    auto c = eval(f, *fl.stopExpr, condParams575());
                    if (!c) {
                        f.invalid = true;
                        return;
                    }
                    if (sval(*c) == 0)
                        break;
                }
                stmt(f, fl.body);
                if (f.invalid)
                    return;
                if (f.cont)
                    f.cont = false;
                else if (f.brk) {
                    f.brk = false;
                    break;
                }
                if (f.ret)
                    return;
                for (auto* se : fl.steps) {
                    exprStmt(f, *se);
                    if (f.invalid)
                        return;
                }
                if (tick()) {
                    f.invalid = true;
                    return;
                }
            }
            return;
        }
        case SK::WhileLoop:
        case SK::DoWhileLoop: {
            bool isDo = st.kind == SK::DoWhileLoop;
            const Expression& cond = isDo ? st.as<slang::ast::DoWhileLoopStatement>().cond
                                          : st.as<slang::ast::WhileLoopStatement>().cond;
            const slang::ast::Statement& body =
                isDo ? st.as<slang::ast::DoWhileLoopStatement>().body
                     : st.as<slang::ast::WhileLoopStatement>().body;
            for (bool first = true;; first = false) {
                if (!(isDo && first)) {
                    auto c = eval(f, cond, condParams575());
                    if (!c) {
                        f.invalid = true;
                        return;
                    }
                    if (sval(*c) == 0)
                        break;
                }
                stmt(f, body);
                if (f.invalid)
                    return;
                if (f.cont)
                    f.cont = false;
                else if (f.brk) {
                    f.brk = false;
                    break;
                }
                if (f.ret)
                    return;
                if (tick()) {
                    f.invalid = true;
                    return;
                }
            }
            return;
        }
        case SK::RepeatLoop: {
            auto& rl = st.as<slang::ast::RepeatLoopStatement>();
            auto c = eval(f, rl.count, condParams575());
            if (!c) {
                f.invalid = true;
                return;
            }
            for (int64_t i = 0; i < sval(*c); i++) {
                stmt(f, rl.body);
                if (f.invalid || f.ret)
                    return;
                f.brk = f.cont = false;
                if (tick()) {
                    f.invalid = true;
                    return;
                }
            }
            return;
        }
        case SK::Break:
            f.brk = true;
            return;
        case SK::Continue:
            f.cont = true;
            return;
        default:
            f.invalid = true;
            return;
        }
    }

    // verifier fix R11V497_PARAMACT_OFF — an actual of a call at a reduced
    // design expression that reads a PARAMETER.  Surelog evaluates the
    // definition's call (the listing every instance shares) with the
    // parameter's DECLARED literal, never an instance override (golden
    // v11u497 h09 h10 k24 k51: `f(P)` under #(.P(5)) and #(.P(0)) or #(.P(7))
    // takes the arm of the declared P = 1, in the definition and in every
    // instance listing); a parameter in an operation, or one whose
    // declaration is not a literal, leaves the formal unvalued (h11
    // `f(P + 1)`, h12 `f(L)` with L = P * 2: nothing stamped).  Returns true
    // when it decided (see inBody497 for the functions it applies to).
    // Only a function the definition itself declares (a module, interface or
    // generate-scope function, compiled with the definition): a PACKAGE or
    // compilation-unit function is evaluated with the instance's value
    // (r11u232 FA fa03 `q::cnt(M)`, M = '0 under #(.M(3'b101)): the fold
    // carries the RETURN typespec, the type the `r++` run leaves).
    static bool inBody497(const SubroutineSymbol& sub) {
        for (auto* sc = sub.getParentScope(); sc; sc = sc->asSymbol().getParentScope()) {
            auto k = sc->asSymbol().kind;
            if (k == SymbolKind::InstanceBody)
                return true;
            if (k == SymbolKind::Package || k == SymbolKind::CompilationUnit ||
                k == SymbolKind::Root || k == SymbolKind::ClassType)
                return false;
        }
        return false;
    }
    bool defParamActual497(const Expression& a0, std::optional<slang::ConstantValue>& v) {
        static const bool on = fixOn(497, "R11V497_PARAMACT_OFF");
        if (!on)
            return false;
        // a DECLARED parameter (a genvar is a parameter to slang too, with no
        // declarator: golden k16 `f(g)` in a generate loop runs with g's
        // value, read by tryEval below)
        auto declared = [](const slang::ast::Symbol& sym) {
            if (sym.kind != SymbolKind::Parameter)
                return false;
            auto& ps = sym.as<slang::ast::ParameterSymbol>();
            auto* d1 = ps.defaultValSyntax;
            auto* d2 = ps.getSyntax();
            return (d1 && d1->kind == slang::syntax::SyntaxKind::Declarator) ||
                   (d2 && d2->kind == slang::syntax::SyntaxKind::Declarator);
        };
        // a cast is no operation (v11u232 FX fx01 `q::mask_t'(M)` runs)
        const Expression* ap = &a0;
        for (;;) {
            auto& e = stripImplicitConv(*ap);
            if (e.kind == ExpressionKind::Conversion) {
                ap = &e.as<slang::ast::ConversionExpression>().operand();
                continue;
            }
            ap = &e;
            break;
        }
        auto& a = *ap;
        if (a.kind == ExpressionKind::NamedValue &&
            declared(a.as<slang::ast::NamedValueExpression>().symbol)) {
            auto& ps = a.as<slang::ast::NamedValueExpression>().symbol.as<slang::ast::ParameterSymbol>();
            // the DECLARED literal, written in any literal form (r11u232 FA
            // fa03 `M = '0`, fa15 `M = 3'b110` under #(.M(3'b101)) fold with
            // the run's typed result); a declaration that is not a literal
            // leaves the formal unvalued (h12 `L = P * 2`)
            const slang::syntax::DeclaratorSyntax* dcl = nullptr;
            if (auto* d1 = ps.defaultValSyntax; d1 && d1->kind == slang::syntax::SyntaxKind::Declarator)
                dcl = &d1->as<slang::syntax::DeclaratorSyntax>();
            else if (auto* d2 = ps.getSyntax(); d2 && d2->kind == slang::syntax::SyntaxKind::Declarator)
                dcl = &d2->as<slang::syntax::DeclaratorSyntax>();
            if (!dcl || !dcl->initializer || !ps.getParentScope())
                return true;
            const slang::syntax::ExpressionSyntax* ix = dcl->initializer->expr.get();
            using SKs = slang::syntax::SyntaxKind;
            if (ix->kind != SKs::IntegerLiteralExpression &&
                ix->kind != SKs::UnbasedUnsizedLiteralExpression &&
                ix->kind != SKs::IntegerVectorExpression)
                return true;
            auto& pt = ps.getType();
            if (!pt.isIntegral())
                return true;
            slang::ast::ASTContext cx(*ps.getParentScope(), slang::ast::LookupLocation::max);
            auto& be = slang::ast::Expression::bind(*ix, cx);
            slang::ConstantValue cv = tryEval557(cx, be);
            if (!cv || !cv.isInteger() || cv.integer().hasUnknown())
                return true;
            auto w = (bitwidth_t)pt.getBitWidth();
            if (ix->kind == SKs::UnbasedUnsizedLiteralExpression && (bool)cv.integer().reductionOr()) {
                slang::SVInt ones(w, 0, pt.isSigned());
                v = slang::ConstantValue(~ones);
            }
            else
                v = cv.convertToInt(w, pt.isSigned(), false);
            return true;
        }
        bool param = false;
        a.visit(makeVisitor([&](auto& vv, const slang::ast::NamedValueExpression& nv) {
            if (declared(nv.symbol))
                param = true;
            vv.visitDefault(nv);
        }));
        return param;
    }

    // § selectActualStopsRun750: an index that reads a module net or variable
    static bool readsSig750(const Expression& e) {
        bool sig = false;
        e.visit(makeVisitor([&](auto& v, const slang::ast::NamedValueExpression& nv) {
            auto k = nv.symbol.kind;
            if (k == SymbolKind::Net || k == SymbolKind::Variable)
                sig = true;
            v.visitDefault(nv);
        }));
        return sig;
    }
    // § selectActualStopsRun750: what reduceExpr makes of a select written
    // on a name.  0: not such a select (or a parameter's that does not stop:
    // abstains); 1: a bit_select or var_select of a signal that stays
    // unreduced; 2: one whose reduction sets invalidValue; 3: a lone part or
    // indexed-part select of a signal (the operand scan refuses it)
    static int selKind750(const Expression& e0) {
        const Expression* b = &stripImplicitConv(e0);
        int n = 0;
        bool range = false, sig = false;
        while (b->kind == ExpressionKind::ElementSelect || b->kind == ExpressionKind::RangeSelect) {
            ++n;
            if (b->kind == ExpressionKind::RangeSelect) {
                range = true;
                b = &stripImplicitConv(b->as<slang::ast::RangeSelectExpression>().value());
            }
            else {
                auto& es = b->as<slang::ast::ElementSelectExpression>();
                if (readsSig750(es.selector()))
                    sig = true;
                b = &stripImplicitConv(es.value());
            }
        }
        if (!n || b->kind != ExpressionKind::NamedValue)
            return 0;
        auto k = b->as<slang::ast::NamedValueExpression>().symbol.kind;
        if (k == SymbolKind::Parameter)
            return (n == 1 && !range && sig) ? 2 : 0;
        if (k != SymbolKind::Net && k != SymbolKind::Variable)
            return 0;
        if (n == 1)
            return range ? 3 : (sig ? 2 : 1);
        return (range || sig) ? 2 : 1;
    }
    // § selectActualStopsRun750: does reducing this actual set invalidValue?
    static bool argStops750(const Expression& a0) {
        auto& a = stripImplicitConv(a0);
        if (selKind750(a) == 2)
            return true;
        if (a.kind != ExpressionKind::Concatenation)
            return false;
        auto ops = a.as<slang::ast::ConcatenationExpression>().operands();
        // the operand scan: a kind it refuses leaves the concatenation as
        // written (no reduction, no invalidValue)
        for (auto* o0 : ops) {
            auto& o = stripImplicitConv(*o0);
            switch (o.kind) {
                case ExpressionKind::IntegerLiteral:
                case ExpressionKind::UnbasedUnsizedIntegerLiteral:
                case ExpressionKind::UnaryOp:
                case ExpressionKind::BinaryOp:
                case ExpressionKind::ConditionalOp:
                case ExpressionKind::Concatenation:
                case ExpressionKind::Replication:
                    break;
                case ExpressionKind::NamedValue:
                    if (o.as<slang::ast::NamedValueExpression>().symbol.kind !=
                        SymbolKind::Parameter)
                        return false;
                    break;
                case ExpressionKind::ElementSelect:
                case ExpressionKind::RangeSelect: {
                    const int sk = selKind750(o);
                    if (sk == 0 || sk == 3)
                        return false;
                    break;
                }
                default:
                    return false;
            }
        }
        // the reduction in order: a literal or an integral parameter name
        // folds and the next operand is reduced; the first operand that stays
        // non-constant ends it
        for (auto* o0 : ops) {
            auto& o = stripImplicitConv(*o0);
            if (o.kind == ExpressionKind::IntegerLiteral ||
                o.kind == ExpressionKind::UnbasedUnsizedIntegerLiteral)
                continue;
            if (o.kind == ExpressionKind::NamedValue) {
                if (o.type && o.type->isIntegral())
                    continue;
                return false;
            }
            if (o.kind == ExpressionKind::ElementSelect || o.kind == ExpressionKind::RangeSelect)
                return selKind750(o) == 2;
            return false;
        }
        return false;
    }
    // One evaluation of `ce`.  `outer` is the calling frame (null at a
    // reduced design expression, whose actuals slang reads in place).
    // Returns true when the run went through and handed back no value
    // (R11V497_CALLFAIL_OFF below).
    bool runCall(const CallExpression& ce, Frame* outer) {
        auto* sp = std::get_if<const SubroutineSymbol*>(&ce.subroutine);
        if (!sp || !*sp || ce.isSystemCall())
            return false;
        const SubroutineSymbol& sub = **sp;
        if (sub.subroutineKind != slang::ast::SubroutineKind::Function ||
            sub.flags.has(slang::ast::MethodFlags::DPIImport) ||
            sub.flags.has(slang::ast::MethodFlags::Pure) ||
            sub.flags.has(slang::ast::MethodFlags::InterfaceExtern) ||
            sub.flags.has(slang::ast::MethodFlags::ModportExport) ||
            sub.flags.has(slang::ast::MethodFlags::Virtual) ||
            sub.thisVar)
            return false;
        // § evalFuncRecurse521 (r11u521, R11U521_RECURSE_OFF) — A RECURSIVE
        // CALL IS RUN TOO.  ExprEval::evalFunc has no recursion guard
        // (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8363,
        // evalStmt's nested func_call reaches evalFunc again through
        // reduceExpr), so `pow = base * pow(base, exp - 1)` runs down to the
        // arm its valued actual selects and stamps that literal (golden
        // tools/probe/r11u521repro/cases/R r01-r03 r05 r06; uhdm2rtlil
        // recursive_function_const_depth).  This replay stops at depth 64
        // (fewer stamps, never more).
        static const bool rec521 = lawOn(521, "R11U521_RECURSE_OFF");
        // verifier fix R11V521_DEPTH_OFF (v11u521): Surelog has no limit, a
        // re-entry depth of 1024 covers golden tools/probe/v11u521repro/cases/R
        // q04 (100), q08 (70), q09 (1001); the step budget bounds the time
        static const int maxDepth521 = lawFixOn(521, "R11V521_DEPTH_OFF") ? 1024 : 64;
        if (active.count(&sub) && !(rec521 && recDepth521 < maxDepth521))
            return false;
        if (active.size() > 16)
            return false;
        // verifier fix R11V497_DOTCALL_OFF — a call through a hierarchical or
        // interface-port name (`b.f(a)`) is a method call to Surelog, never
        // a func_call reduceExpr hands to evalFunc (getTaskFunc looks the
        // bare name up in the calling instance): golden v11u497 k14 stays
        // bare.
        static const bool dot497 = fixOn(497, "R11V497_DOTCALL_OFF");
        if (dot497 && ce.syntax) {
            const slang::syntax::SyntaxNode* n = ce.syntax;
            if (n->kind == slang::syntax::SyntaxKind::InvocationExpression)
                n = n->as<slang::syntax::InvocationExpressionSyntax>().left;
            if (n && n->kind == slang::syntax::SyntaxKind::ScopedName &&
                n->as<slang::syntax::ScopedNameSyntax>().separator.kind ==
                    slang::parsing::TokenKind::Dot)
                return false;
        }
        // § selectActualStopsRun750 (r11u750, R11U750_SELACTSTOP_OFF) — AN
        // ACTUAL WHOSE REDUCTION SETS invalidValue RUNS NO BODY.  evalFunc's
        // "set args" loop reduces every actual with the run's own invalidValue
        // (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp
        // 8911-9005) and evalStmt returns at once on it (8476), so nothing of
        // the body is stamped and the call hands back no value (a later call
        // of the same reduced expression is not run: R11V497_CALLFAIL_OFF).
        // reduceExpr sets it on a select of a design signal Surelog cannot
        // index: a bit_select whose index reads a signal (7057-7063, get_value
        // of an unreduced index), a var_select (two or more selects) with a
        // range or indexed-range select or an index that reads a signal
        // (7381-7428: every index goes through get_value; a part_select of a
        // signal stays a part_select).  A concatenation actual passes it on
        // when every operand is of a kind its operand scan admits (4684-4705:
        // a module net or variable name or a lone part select keeps the
        // operation unreduced) and its operands, reduced in order until the
        // first one that stays non-constant (5672-5921; a nested
        // concatenation is not reduced), reach such a select.  Pairs
        // tools/probe/r11u750repro/CLAUSES (golden stamps the for-init
        // literal of the body when the run goes on and leaves it bare when
        // it stops); Surelog Earlgrey_0_1 prim_gate_gen's
        // `sbox4_32bit({inner_data[l][1:0], ...})`.  A top-level call only; a
        // parameter's var_select with a range, other operators and
        // replications around the select (golden stops there too: c33, c36)
        // and call operands abstain.  (The test stands after the formals'
        // direction check below.)
        auto formals = sub.getArguments();
        auto args = ce.arguments();
        std::vector<std::optional<slang::ConstantValue>> vals;
        for (size_t i = 0; i < args.size(); i++) {
            std::optional<slang::ConstantValue> v;
            if (outer)
                v = eval(*outer, *args[i]);
            else if (inBody497(sub) && !paramRoot521 && defParamActual497(*args[i], v)) {
                // verifier fix R11V497_PARAMACT_OFF: v set (or left unvalued)
            }
            else {
                slang::ast::ASTContext cx(sub.getCompilation().getRoot(),
                                          slang::ast::LookupLocation::max);
                slang::ConstantValue cv = tryEval557(cx, *args[i]);
                if (cv && cv.isInteger() && !cv.integer().hasUnknown())
                    v = cv;
            }
            vals.push_back(v);
        }
        for (auto* fa : formals)
            if (fa->direction != slang::ast::ArgumentDirection::In)
                return false;
        // § selectActualStopsRun750 (see above)
        static const bool selStop750 = lawOn(750, "R11U750_SELACTSTOP_OFF");
        if (selStop750 && !outer)
            for (auto* a750 : args)
                if (argStops750(*a750)) {
                    lawTrace(750, "§ selectActualStopsRun750", std::string(sub.name));
                    retOwner[&ce] = nullptr;
                    retLit646.erase(&ce);
                    retBin553.erase(&ce);
                    if (clobber559)
                        lastRet559.reset();
                    return true;
                }
        slang::ast::EvalContext ctx(slang::ast::ASTContext(
            *sub.getParentScope(), slang::ast::LookupLocation::max));
        ctx.flags |= rc557(sub, &ce); // § requireConstantEval557
        if (!ctx.pushFrame(sub, ce.sourceRange.start(), slang::ast::LookupLocation::max))
            return false;
        Frame f{&ctx, &sub};
        if (outer) {
            f.shadow = outer->shadow;
            for (auto* fa : outer->sub->getArguments())
                f.shadow.insert(fa->name);
            for (auto& kv : outer->own)
                f.shadow.insert(kv.first->name);
        }
        // § evalFuncUnvaluedOpStops702: a formal is unvalued for Surelog
        // only when its actual reads a signal; an actual our replay merely
        // cannot value (a nested call, `flip(flip(P))`) Surelog may value
        for (size_t i = 0; i < formals.size() && i < args.size(); i++) {
            if (vals.size() > i && vals[i])
                continue;
            bool sig = false;
            args[i]->visit(makeVisitor(
                [&](auto& v, const slang::ast::NamedValueExpression& nv) {
                    auto k = nv.symbol.kind;
                    if (k == SymbolKind::Net || k == SymbolKind::Port ||
                        (k == SymbolKind::Variable && !isLocalOf(nv.symbol, sub) &&
                         !(outer && isLocalOf(nv.symbol, *outer->sub))))
                        sig = true;
                    else if (outer && k == SymbolKind::FormalArgument &&
                             outer->sigArg702.count(&nv.symbol))
                        sig = true;
                    v.visitDefault(nv);
                },
                [&](auto&, const slang::ast::HierarchicalValueExpression&) { sig = true; }));
            if (sig)
                f.sigArg702.insert(formals[i]);
        }
        // a valued actual is bound to its formal (and carries the formal's
        // type: evalFunc's "set args" loop, ExprEval.cpp:8464-8470)
        for (size_t i = 0; i < formals.size() && i < vals.size(); i++) {
            auto& ft = formals[i]->getType();
            if (!vals[i] || !ft.isIntegral())
                continue;
            f.own[formals[i]] = formals[i];
            ctx.createLocal(formals[i],
                            vals[i]->convertToInt((bitwidth_t)ft.getBitWidth(), ft.isSigned(),
                                                  ft.isFourState()));
        }
        // § arrayFormalHoldsActual681 (r11u681, R11U681_ARRAYFORMAL_OFF) — AN
        // UNPACKED-ARRAY FORMAL HOLDS ITS ACTUAL'S VALUE IN THE REPLAY.
        // evalFunc's "set args" loop binds every actual it can reduce to its
        // formal, an unpacked array's included (third_party/Surelog/
        // third_party/UHDM/templates/ExprEval.cpp:8427-8470), so an `if` whose
        // condition reads an element of the formal (`if (SRC[i] > M)`) takes
        // its arm and the run goes on: golden tests/probe/r11u681repro/cases/E
        // e10 (the fold binds the function's own `int unsigned`, the owner of
        // § typedParamFoldTs519), tools/probe/r11u681repro/cases/E e13 / e14
        // (the literal of the arm the
        // element's value selects is the one stamped); Surelog
        // ArrayExprFuncArg.  The replay bound only integral actuals, so the
        // condition read an unset formal and the run stopped.  A top-level
        // call of the replay only (a nested call's array actual, a pattern
        // actual (§ evalFuncPatElemTs537's ground) and an element type that is
        // not integral abstain).
        if (!outer && lawOn(681, "R11U681_ARRAYFORMAL_OFF"))
            for (size_t i = 0; i < formals.size() && i < args.size(); i++) {
                if (vals[i])
                    continue;
                auto& ft = formals[i]->getType().getCanonicalType();
                if (ft.kind != SymbolKind::FixedSizeUnpackedArrayType ||
                    !ft.as<slang::ast::FixedSizeUnpackedArrayType>()
                         .elementType.isIntegral())
                    continue;
                if (stripImplicitConv(*args[i]).kind ==
                    ExpressionKind::SimpleAssignmentPattern)
                    continue;
                if (inBody497(sub) && !paramRoot521)
                    continue;
                // § arrayFormalScope681v (v11u681, R11V681_ARRAYPKG_OFF) — a
                // run that is not a module's parameter, declared range or
                // generate header (a package's parameter) abstains: golden
                // writes the arm's literal as the package parameter's value
                // and leaves the body's literal unstamped (pair
                // tools/probe/v11u681repro/cases/A a10m / a10)
                if (!paramRoot521 && fixOn(681, "R11V681_ARRAYPKG_OFF"))
                    continue;
                // § arrayFormalRange681v (v11u681, R11V681_ARRAYRANGE_OFF) —
                // golden reads the formal's element i as the ACTUAL's element
                // of index i (an actual `[2:0]` into a formal `[0:2]`: a[0] is
                // the actual's [0]); the replay binds by position, so an
                // actual whose range is not the formal's abstains (pairs
                // tools/probe/v11u681repro/cases/A a01s / a01, a01r / a01t)
                if (fixOn(681, "R11V681_ARRAYRANGE_OFF")) {
                    auto& at = stripImplicitConv(*args[i]).type->getCanonicalType();
                    auto& fr = ft.as<slang::ast::FixedSizeUnpackedArrayType>().range;
                    if (at.kind != SymbolKind::FixedSizeUnpackedArrayType ||
                        at.as<slang::ast::FixedSizeUnpackedArrayType>().range != fr)
                        continue;
                }
                slang::ast::ASTContext cx(sub.getCompilation().getRoot(),
                                          slang::ast::LookupLocation::max);
                slang::ConstantValue cv = tryEval557(cx, *args[i]);
                if (!cv || !cv.isUnpacked())
                    continue;
                bool ok = true;
                for (auto& el : cv.elements())
                    if (!el.isInteger() || el.integer().hasUnknown())
                        ok = false;
                if (!ok || cv.elements().size() !=
                               ft.as<slang::ast::FixedSizeUnpackedArrayType>().range.width())
                    continue;
                f.own[formals[i]] = formals[i];
                ctx.createLocal(formals[i], cv);
                lawTrace(681, "§ arrayFormalHoldsActual681", std::string(formals[i]->name));
            }
        // § evalFuncPatElemTs537: a pattern actual is the formal's value
        if (patElemOn537())
            for (size_t i = 0; i < formals.size() && i < args.size(); i++) {
                auto& a = stripImplicitConv(*args[i]);
                if (a.kind == ExpressionKind::SimpleAssignmentPattern &&
                    formals[i]->getType().getCanonicalType().kind ==
                        SymbolKind::FixedSizeUnpackedArrayType)
                    f.pat537[formals[i]] = &a;
            }
        const bool reentry521 = !active.insert(&sub).second;
        if (reentry521)
            ++recDepth521;
        stmt(f, body557(sub));
        if (reentry521)
            --recDepth521;
        else
            active.erase(&sub);
        const slang::ast::Symbol* ro = nullptr;
        if (!f.invalid && sub.returnValVar) {
            auto it = f.own.find(sub.returnValVar);
            if (it != f.own.end())
                ro = it->second;
        }
        retOwner[&ce] = ro;
        if (retLitOn646()) {
            auto it = sub.returnValVar ? f.lit646.find(sub.returnValVar) : f.lit646.end();
            if (!f.invalid && it != f.lit646.end())
                retLit646[&ce] = it->second;
            else
                retLit646.erase(&ce);
        }
        if (selBinOn553() && !f.invalid && sub.returnValVar && f.bin553.count(sub.returnValVar))
            retBin553[&ce] = f.bin553[sub.returnValVar];
        else
            retBin553.erase(&ce);
        const bool failed = f.invalid || !sub.returnValVar ||
                            !ctx.findLocal(sub.returnValVar);
        // § varSelWriteClobbers559: the top call's value under the model
        if (clobber559 && !outer) {
            lastRet559.reset();
            if (!failed && f.retFresh559)
                if (auto* p = ctx.findLocal(sub.returnValVar);
                    p && p->isInteger() && !p->integer().hasUnknown())
                    lastRet559 = p->integer();
        }
        ctx.popFrame();
        return failed;
    }
    // verifier fix R11V497_CALLFAIL_OFF — a call whose evaluation hands back
    // no constant (its result still names a formal: reduceExpr's func_call
    // arm sets invalidValue, ExprEval.cpp `leaks_formal`) leaves the shared
    // invalidValue set, and evalStmt returns at once on it: no later call of
    // the same reduced expression is run (golden v11u497 h04 `g(a) + h(b)`,
    // k42 `f(a) ^ g(b)`: h and g stay bare), and inside a body the statement
    // list stops after that statement.  A run this replay could not finish
    // counts as such a call too (fewer stamps, never more).
    static bool callFailOn() {
        static const bool on = fixOn(497, "R11V497_CALLFAIL_OFF");
        return on;
    }
};

// The ancestors of `target` below `root`, outermost first.
struct Path497
    : public slang::ast::ASTVisitor<Path497, slang::ast::VisitFlags::Expressions> {
    const Expression* target = nullptr;
    std::vector<const Expression*> stack, path;
    bool found = false;
    template<typename T>
    void handle(const T& t) {
        if (found)
            return;
        if constexpr (std::is_base_of_v<Expression, T>) {
            if ((const Expression*)&t == target) {
                found = true;
                path = stack;
                return;
            }
            stack.push_back(&t);
            visitDefault(t);
            stack.pop_back();
        }
        else
            visitDefault(t);
    }
};
// Does reduceExpr, run over a reduced DESIGN expression `root` (a continuous
// assignment, a parameter or declaration initializer, a range, a generate
// header), reach the call?  § evalFuncOpReduceGate195's operator rules at the
// top of the design, where parameters hold values (golden grid E): the
// operators reduceExpr has a case for, XOR among them since v1.88 (e03), pass
// unless an operand is a module net or variable or a range select (e01 e02
// e12); `===` and the other absentees do not (e06); a conditional passes to
// the arm its constant condition selects (e08; r11u23 c29 `(P != PNone) ? ..
// : f4()`), none when the condition does not reduce (e05); a select index, a
// call argument, a concatenation, a cast pass (r11u312 ms12 `s.f[fn()]`, e04
// e10 e11).
static bool topReach497(const Expression& root, const CallExpression& call) {
    using namespace slang::ast;
    Path497 pf;
    pf.target = &call;
    root.visit(pf);
    if (!pf.found)
        return true;
    auto bad = [](const Expression& o) {
        auto& so = stripImplicitConv(o);
        if (so.kind == ExpressionKind::RangeSelect)
            return true;
        if (so.kind != ExpressionKind::NamedValue)
            return false;
        auto k = so.as<NamedValueExpression>().symbol.kind;
        return k == SymbolKind::Net || k == SymbolKind::Variable;
    };
    for (size_t i = 0; i < pf.path.size(); i++) {
        auto* a = pf.path[i];
        const Expression* nxt = i + 1 < pf.path.size() ? pf.path[i + 1] : &call;
        switch (a->kind) {
        case ExpressionKind::Assignment:
            if (a != &root || a->as<AssignmentExpression>().isCompound())
                return false;
            break;
        case ExpressionKind::Conversion:
        case ExpressionKind::Call:
        case ExpressionKind::ElementSelect:
        case ExpressionKind::Concatenation:
        case ExpressionKind::Replication:
            break;
        case ExpressionKind::UnaryOp:
            switch (a->as<UnaryExpression>().op) {
            case UnaryOperator::Plus: case UnaryOperator::Minus:
            case UnaryOperator::BitwiseNot: case UnaryOperator::BitwiseAnd:
            case UnaryOperator::BitwiseOr: case UnaryOperator::BitwiseXor:
            case UnaryOperator::BitwiseNand: case UnaryOperator::BitwiseNor:
            case UnaryOperator::BitwiseXnor: case UnaryOperator::LogicalNot:
                break;
            default:
                return false;
            }
            break;
        case ExpressionKind::BinaryOp: {
            auto& be = a->as<BinaryExpression>();
            switch (be.op) {
            case BinaryOperator::Add: case BinaryOperator::Subtract:
            case BinaryOperator::Multiply: case BinaryOperator::Divide:
            case BinaryOperator::Mod: case BinaryOperator::BinaryAnd:
            case BinaryOperator::BinaryOr: case BinaryOperator::BinaryXor:
            case BinaryOperator::Equality: case BinaryOperator::Inequality:
            case BinaryOperator::GreaterThanEqual: case BinaryOperator::GreaterThan:
            case BinaryOperator::LessThanEqual: case BinaryOperator::LessThan:
            case BinaryOperator::LogicalAnd: case BinaryOperator::LogicalOr:
            case BinaryOperator::LogicalShiftLeft: case BinaryOperator::LogicalShiftRight:
            case BinaryOperator::ArithmeticShiftLeft:
            case BinaryOperator::ArithmeticShiftRight: case BinaryOperator::Power:
                break;
            default:
                return false;
            }
            if (bad(be.left()) || bad(be.right()))
                return false;
            break;
        }
        case ExpressionKind::ConditionalOp: {
            auto& co = a->as<ConditionalExpression>();
            if (co.conditions.size() != 1 || co.conditions[0].pattern)
                return false;
            if (nxt == co.conditions[0].expr)
                break;
            auto* sp = std::get_if<const SubroutineSymbol*>(&call.subroutine);
            if (!sp || !*sp)
                return false;
            ASTContext cx((*sp)->getCompilation().getRoot(), LookupLocation::max);
            slang::ConstantValue cv = tryEval557(cx, *co.conditions[0].expr);
            if (!cv || !cv.isInteger() || cv.integer().hasUnknown())
                return false;
            const bool tk = (bool)cv.integer().reductionOr();
            if (nxt != (tk ? &co.left() : &co.right()))
                return false;
            break;
        }
        default:
            return false;
        }
    }
    return true;
}

// The reduced design expressions: a symbol + expression walk with statements
// off (§ elabInvoked), which also skips subroutine and statement-block
// members (their initialisers are body statements in Surelog) and classes.
struct Trig497
    : slang::ast::ASTVisitor<Trig497, slang::ast::VisitFlags::Symbols |
                                          slang::ast::VisitFlags::Expressions> {
    std::vector<const CallExpression*>& out;
    // a continuous assignment whose whole right-hand side is a call
    std::vector<std::pair<const slang::ast::AssignmentExpression*, const CallExpression*>> cas;
    explicit Trig497(std::vector<const CallExpression*>& o) : out(o) {}
    // Calls the AST does not keep: a declared type's packed or unpacked
    // dimension (golden b02, r11u48 g2: `logic [f(2):0] v`) and a generate
    // condition or loop header (b03).  Their syntax is bound again in the
    // declaring scope after emission.
    std::vector<std::pair<const slang::syntax::ExpressionSyntax*, const slang::ast::Scope*>> syn;
    std::set<std::pair<const slang::syntax::SyntaxNode*, const slang::ast::Scope*>> seen;
    // § paramRootCondReads575 verifier fix (v11u575, R11V575_TDEFROOT_OFF) —
    // the typedef a dimension call was found in, and the typedefs that are the
    // declared type of a variable or a parameter
    const slang::ast::TypeAliasType* curAlias575 = nullptr;
    std::map<std::pair<const slang::syntax::SyntaxNode*, const slang::ast::Scope*>,
             const slang::ast::TypeAliasType*>
        synAlias575;
    std::set<const slang::ast::Type*> aliasUsed575;
    void noteAlias575(const slang::ast::Type& t) {
        if (t.isAlias())
            aliasUsed575.insert(&t);
    }
    // the dimension call of a typedef runs with parameters off when the call
    // is inside a struct or union member, or when no variable or parameter is
    // declared with that typedef: golden keeps such a call's body unstamped
    // past a parameter condition (tools/probe/v11u575repro/cases R
    // if_r08, S s01 s05 s10 s11, T t01 t04: a struct member, a union member,
    // a typedef used only by a struct member, unused, used only by a net),
    // and runs it when a variable or a typed parameter has the type (R
    // if_r07, T t02 t03 t08).  Measured; the Surelog site is not decoded
    // (with a literal condition golden does not run these either, s02 t05
    // t07, where the replay already stamps: a residue of laws 497 / 521).
    bool synNoParam575(const slang::syntax::SyntaxNode* n, const slang::ast::Scope* sc) const {
        static const bool fix = lawFixOn(575, "R11V575_TDEFROOT_OFF");
        if (!fix)
            return false;
        auto it = synAlias575.find(std::make_pair(n, sc));
        if (it == synAlias575.end())
            return false;
        for (const slang::syntax::SyntaxNode* q = n->parent; q; q = q->parent) {
            if (q->kind == slang::syntax::SyntaxKind::StructUnionMember)
                return true;
            if (q->kind == slang::syntax::SyntaxKind::TypedefDeclaration)
                break;
        }
        return !aliasUsed575.count(it->second);
    }
    // a defparam overrides a parameter of this instance body: Surelog runs the
    // call with the DEFINITION values (golden v11u575 I i10, as v11u521 p01
    // for actuals), so the instance's values would take another arm
    static bool defparamBody575(const slang::ast::Scope& sc) {
        static const bool fix = lawFixOn(575, "R11V575_DEFPARAM_OFF");
        if (!fix || sc.asSymbol().kind != SymbolKind::InstanceBody)
            return false;
        auto* n = sc.asSymbol().as<slang::ast::InstanceBodySymbol>().hierarchyOverrideNode;
        if (!n)
            return false;
        for (auto& kv : n->paramOverrides)
            if (kv.second.defparam)
                return true;
        return false;
    }
    std::set<const Expression*> defpRoots575;
    void scanSyn(const slang::syntax::SyntaxNode* n, const slang::ast::Scope* sc) {
        if (!n || !sc)
            return;
        if (n->kind == slang::syntax::SyntaxKind::InvocationExpression) {
            if (seen.emplace(n, sc).second) {
                syn.emplace_back(&n->as<slang::syntax::ExpressionSyntax>(), sc);
                if (curAlias575)
                    synAlias575.emplace(std::make_pair(n, sc), curAlias575);
            }
            return;
        }
        for (size_t i = 0; i < n->getChildCount(); i++)
            scanSyn(n->childNode(i), sc);
    }
    void scanDecl(const slang::ast::Symbol& sym) {
        auto* dt = sym.getDeclaredType();
        auto* sc = sym.getParentScope();
        if (!dt || !sc)
            return;
        if (auto* ts = dt->getTypeSyntax())
            scanSyn(ts, sc);
        if (auto* ds = dt->getDimensionSyntax())
            for (auto* d : *ds)
                scanSyn(d, sc);
    }
    void handle(const slang::ast::VariableSymbol& v) {
        if (v.kind == SymbolKind::Variable)
            noteAlias575(v.getType());
        scanDecl(v);
        if (auto* i = v.getInitializer()) {
            gateRoot(*i);
            varInitGate(*i);
        }
        visitDefault(v);
    }
    // verifier fix R11V497_VARINIT_OFF — a module, package, generate or $unit
    // VARIABLE's initializer is not a reduced root: Surelog folds `int w =
    // mk();` without running evalFunc (golden r11u301 CV c02 c04 c11 c13-c17
    // c19 c20, v11u301 VV vv04 vv07 vv10, r11u183 h15: `return 6;` stays
    // bare; vv09 `{mk(), 8'd1}` too).  Only a call under an operator the
    // initializer reduces is run (vv01 `$clog2(8) + mk()`: stamped).
    void varInitGate(const Expression& root) {
        static const bool on = fixOn(497, "R11V497_VARINIT_OFF");
        if (!on)
            return;
        root.visit(makeVisitor([&](auto& vv, const CallExpression& ce) {
            vv.visitDefault(ce);
            if (ce.isSystemCall())
                return;
            Path497 pf;
            pf.target = &ce;
            root.visit(pf);
            bool underOp = false;
            for (auto* a : pf.path)
                if (a->kind == ExpressionKind::BinaryOp || a->kind == ExpressionKind::UnaryOp)
                    underOp = true;
            if (pf.found && !underOp)
                blocked.insert(&ce);
        }));
    }
    void handle(const slang::ast::NetSymbol& v) {
        scanDecl(v);
        if (auto* i = v.getInitializer()) {
            gateRoot(*i);
            netInitGate(*i);
        }
        visitDefault(v);
    }
    // verifier fix R11V497_NETINIT_OFF — a net declaration assignment runs
    // its call only when the call IS the initializer (golden v11u497 n03
    // `wire [15:0] w = oh(a)`: stamped); a call under an operator is not run
    // (n01 `wire [15:0] w = oh(a) & {16{b}}`, Surelog YosysOldOpen
    // omsp_frontend `one_hot16(irq_num) & {16{..}}`: `one_hot16 = 16'h0000`
    // stays bare), where the same right-hand side of an `assign` is (n02).
    void netInitGate(const Expression& root) {
        static const bool on = fixOn(497, "R11V497_NETINIT_OFF");
        if (!on)
            return;
        root.visit(makeVisitor([&](auto& vv, const CallExpression& ce) {
            vv.visitDefault(ce);
            if (ce.isSystemCall())
                return;
            Path497 pf;
            pf.target = &ce;
            root.visit(pf);
            bool bare = pf.found;
            for (auto* a : pf.path)
                if (a->kind != ExpressionKind::Conversion)
                    bare = false;
            if (pf.found && !bare)
                blocked.insert(&ce);
        }));
    }
    void handle(const slang::ast::TypeAliasType& v) {
        curAlias575 = &v;
        scanDecl(v);
        curAlias575 = nullptr;
        visitDefault(v);
    }
    void genHeader(const slang::ast::Symbol& b) {
        auto* sc = b.getParentScope();
        for (auto* n = b.getSyntax(); n; n = n->parent) {
            if (n->kind == slang::syntax::SyntaxKind::IfGenerate) {
                scanSyn(n->as<slang::syntax::IfGenerateSyntax>().condition, sc);
                return;
            }
            if (n->kind == slang::syntax::SyntaxKind::CaseGenerate) {
                scanSyn(n->as<slang::syntax::CaseGenerateSyntax>().condition, sc);
                return;
            }
            if (n->kind == slang::syntax::SyntaxKind::LoopGenerate) {
                auto& lg = n->as<slang::syntax::LoopGenerateSyntax>();
                scanSyn(lg.initialExpr, sc);
                scanSyn(lg.stopExpr, sc);
                scanSyn(lg.iterationExpr, sc);
                return;
            }
            if (n->kind == slang::syntax::SyntaxKind::ModuleDeclaration ||
                n->kind == slang::syntax::SyntaxKind::InterfaceDeclaration ||
                n->kind == slang::syntax::SyntaxKind::ProgramDeclaration)
                return;
        }
    }
    void handle(const slang::ast::GenerateBlockSymbol& g) {
        genHeader(g);
        if (!g.isUninstantiated)
            visitDefault(g);
    }
    void handle(const slang::ast::GenerateBlockArraySymbol& g) {
        genHeader(g);
        visitDefault(g);
    }
    // calls a reduced root does not reach (§ evalFuncOpReduceGate195's path:
    // golden E e01 `f(a) + o`, e05 `c ? f(a) : 0`, e06 `===` stay bare)
    std::set<const CallExpression*> blocked;
    // each call's reduced root, and every root's calls in evaluation order
    // (arguments first: R11V497_CALLFAIL_OFF)
    std::map<const CallExpression*, const Expression*> rootOf;
    std::map<const Expression*, std::vector<const CallExpression*>> rootCalls;
    void gateRoot(const Expression& root) {
        root.visit(makeVisitor([&](auto& v, const CallExpression& ce) {
            if (!ce.isSystemCall() && !topReach497(root, ce))
                blocked.insert(&ce);
            v.visitDefault(ce);
            if (!ce.isSystemCall()) {
                rootOf.emplace(&ce, &root);
                rootCalls[&root].push_back(&ce);
            }
        }));
    }
    // § paramFoldRetTs515 — a value parameter written without a type whose
    // whole initializer is a call (`localparam P = f(3);`)
    std::vector<std::pair<const slang::ast::ParameterSymbol*, const CallExpression*>> pas;
    std::vector<std::pair<const slang::ast::ParameterSymbol*, const CallExpression*>> pasT519;
    // § binNameFollows718: (child parameter, the parameter its override names)
    std::vector<std::pair<const slang::ast::ParameterSymbol*, const slang::ast::ParameterSymbol*>>
        ov718;
    // § paramActInstVal521: the reduced roots that are a parameter's initializer
    std::set<const Expression*> paramRoots;
    // R11V521_IMPCLONE_OFF: the calls of a package subroutine's direct return
    std::set<const CallExpression*> pkgRet521;
    // verifier fix R11V521_DEFPARAM_OFF (v11u521) — a call whose actuals
    // read, directly or through the body's other parameters, a parameter a
    // DEFPARAM overrides abstains: Surelog runs it with that parameter's
    // DEFINITION value (golden tools/probe/v11u521repro/cases/PA p01:
    // `defparam u.P = 5` and the stamp is the P = 1 arm's `t = 8`; p18: a
    // defparam on another parameter keeps the instance values), so the
    // instance's values would stamp the other arm's literal
    static bool readsDefparam521(const Expression& e, const slang::ast::Scope& sc,
                                 int depth = 0) {
        static const bool fix = lawFixOn(521, "R11V521_DEFPARAM_OFF");
        if (!fix || depth > 32 || sc.asSymbol().kind != SymbolKind::InstanceBody)
            return false;
        auto* n = sc.asSymbol().as<slang::ast::InstanceBodySymbol>().hierarchyOverrideNode;
        if (!n || n->paramOverrides.empty())
            return false;
        bool hit = false;
        e.visit(makeVisitor([&](auto& v, const slang::ast::NamedValueExpression& nv) {
            if (hit || nv.symbol.kind != SymbolKind::Parameter ||
                nv.symbol.getParentScope() != &sc)
                return;
            auto& ps = nv.symbol.as<slang::ast::ParameterSymbol>();
            if (auto* sx = ps.getSyntax()) {
                auto it = n->paramOverrides.find(sx);
                if (it != n->paramOverrides.end() && it->second.defparam) {
                    hit = true;
                    return;
                }
            }
            if (auto* i = ps.getInitializer())
                hit = readsDefparam521(*i, sc, depth + 1);
            v.visitDefault(nv);
        }));
        return hit;
    }
    void handle(const slang::ast::ParameterSymbol& p) {
        noteAlias575(p.getType());
        if (auto* i = p.getInitializer()) {
            gateRoot(*i);
            // a module / interface / program parameter (a generate block's
            // abstains: golden PA a16 types its stamp otherwise)
            if (auto* psc = p.getParentScope();
                psc && psc->asSymbol().kind == SymbolKind::InstanceBody &&
                !readsDefparam521(*i, *psc)) {
                paramRoots.insert(i);
                if (defparamBody575(*psc))
                    defpRoots575.insert(i);
            }
            auto& r = stripImplicitConv(*i);
            const slang::syntax::DataTypeSyntax* ts =
                p.getDeclaredType() ? p.getDeclaredType()->getTypeSyntax() : nullptr;
            const bool implicit =
                !ts || (ts->kind == slang::syntax::SyntaxKind::ImplicitType &&
                        ts->as<slang::syntax::ImplicitTypeSyntax>().dimensions.empty() &&
                        !ts->as<slang::syntax::ImplicitTypeSyntax>().signing);
            // § paramFoldRetTs515 defparam (v11u515) — a defparam'd value
            // replaces the call (slang keeps the default initializer and sets
            // the value, ParameterBuilder.cpp:276-285): the elaborated value
            // is the defparam's, untyped (golden v11u515 a47).
            // R11V515_DEFPARAM_OFF.
            bool dp515 = false;
            if (fixOn(515, "R11V515_DEFPARAM_OFF"))
                if (auto* sc = p.getParentScope();
                    sc && sc->asSymbol().kind == SymbolKind::InstanceBody)
                    if (auto* on = sc->asSymbol()
                                       .as<slang::ast::InstanceBodySymbol>()
                                       .hierarchyOverrideNode;
                        on && p.getSyntax() && on->paramOverrides.count(p.getSyntax()))
                        dp515 = true;
            if (implicit && !dp515 && r.kind == ExpressionKind::Call &&
                !r.as<CallExpression>().isSystemCall())
                pas.emplace_back(&p, &r.as<CallExpression>());
            // § typedParamFoldTs519 — the same whole-call initializer under a
            // declared type
            // (the call written in the declaration itself: an instance's
            // override `.P(f(2))` binds the parent's expression as the
            // initializer, and golden keeps the parameter's own typespec,
            // tests/probe/r11u497repro/cases/B b16)
            if (!implicit && !dp515 && r.kind == ExpressionKind::Call &&
                !r.as<CallExpression>().isSystemCall() && p.getSyntax() &&
                r.syntax && [&] {
                    for (const slang::syntax::SyntaxNode* q = r.syntax; q; q = q->parent.get())
                        if (q == p.getSyntax())
                            return true;
                    return false;
                }())
                pasT519.emplace_back(&p, &r.as<CallExpression>());
            // § binNameFollows718: a parameter whose value is a bare
            // parameter name, an instance's override (`.P(X)`) or its own
            // initializer (`localparam Y = X`, `parameter Q = P`): the
            // parameter, the named one (a defparam'd value abstains)
            if (!dp515 && r.kind == ExpressionKind::NamedValue &&
                r.as<slang::ast::NamedValueExpression>().symbol.kind == SymbolKind::Parameter &&
                &r.as<slang::ast::NamedValueExpression>().symbol != &p)
                ov718.emplace_back(&p, &r.as<slang::ast::NamedValueExpression>()
                                            .symbol.as<slang::ast::ParameterSymbol>());
        }
        visitDefault(p);
    }
    void handle(const slang::ast::ContinuousAssignSymbol& ca) {
        gateRoot(ca.getAssignment());
        auto& e = ca.getAssignment();
        if (e.kind == ExpressionKind::Assignment) {
            auto& r = stripImplicitConv(e.as<slang::ast::AssignmentExpression>().right());
            if (r.kind == ExpressionKind::Call && !r.as<CallExpression>().isSystemCall())
                cas.emplace_back(&e.as<slang::ast::AssignmentExpression>(),
                                 &r.as<CallExpression>());
        }
        visitDefault(ca);
    }
    // A PACKAGE function's direct `return` statements are compiled with
    // Reduce::Yes in the elaborated package (§ pkgRetTopCallArgFormalTs8), so
    // the calls in their expressions are evaluated even when nothing calls
    // the function (golden d06, d07; a nested `return` is not, d08).
    void handle(const SubroutineSymbol& sub) {
        auto* ps = sub.getParentScope();
        if (!ps || ps->asSymbol().kind != SymbolKind::Package ||
            sub.subroutineKind != slang::ast::SubroutineKind::Function)
            return;
        takeReturns(sub);
    }
    void takeReturns(const SubroutineSymbol& sub) {
        auto take = [&](const slang::ast::Statement& st) {
            if (st.kind != slang::ast::StatementKind::Return)
                return;
            if (auto* e = st.as<slang::ast::ReturnStatement>().expr)
                e->visit(slang::ast::makeVisitor([&](auto& v, const CallExpression& ce) {
                    if (!ce.isSystemCall()) {
                        out.push_back(&ce);
                        pkgRet521.insert(&ce);
                    }
                    v.visitDefault(ce);
                }));
        };
        auto& b = body557(sub);
        if (b.kind == slang::ast::StatementKind::List) {
            for (auto* it : b.as<slang::ast::StatementList>().list)
                take(*it);
        }
        else
            take(b);
    }
    // verifier fix R11V497_PROGRAM_OFF — Surelog evaluates no call of a
    // program's continuous assignment (golden v11u497 k15: the program
    // function's `t = 5` stays bare).
    void handle(const slang::ast::InstanceSymbol& i) {
        static const bool prg497 = fixOn(497, "R11V497_PROGRAM_OFF");
        if (prg497 && i.getDefinition().definitionKind == slang::ast::DefinitionKind::Program)
            return;
        visitDefault(i);
    }
    void handle(const slang::ast::StatementBlockSymbol&) {}
    void handle(const slang::ast::ProceduralBlockSymbol&) {}
    // § pkgOutOfBlockRet521 (r11u521, R11U521_OOBRET_OFF) — A CLASS METHOD
    // DEFINED OUT OF BLOCK IN A PACKAGE (`function int c::m(..); return
    // f(x); endfunction`) is compiled where it is written: a package-level
    // paFunction_declaration (third_party/Surelog/src/DesignCompile/
    // CompilePackage.cpp:213-218, the class_scope name resolved by
    // CompileStmt.cpp:2869-2876, § pkgRetOobClassAndImportCloneTs127), so
    // its direct `return` is compiled with the elaborated package's
    // Reduce::Yes (CompileStmt.cpp:834-843) like any package function's
    // (§ pkgRetTopCallArgFormalTs8), and reduceExpr evaluates the call: the
    // callee's first statements are stamped (golden
    // tools/probe/r11u521repro/cases/C c04: `t = 0` typed int; Surelog's UVM
    // rows: uvm_printer::adjust_name's `return uvm_leaf_scope(..)` stamps
    // `bmatches = 0`, uvm_misc.svh:450).  A method written inside the class
    // body stays bare (c01-c03, c05-c08).  A parameterized class abstains.
    void handle(const slang::ast::ClassType& ct) {
        static const bool on = lawOn(521, "R11U521_OOBRET_OFF");
        if (!on || ct.genericClass)
            return;
        auto* ps = ct.getParentScope();
        if (!ps || ps->asSymbol().kind != SymbolKind::Package)
            return;
        std::vector<const SubroutineSymbol*> subs;
        for (auto& m : ct.membersOfType<SubroutineSymbol>())
            subs.push_back(&m);
        for (auto& mp : ct.membersOfType<slang::ast::MethodPrototypeSymbol>())
            if (auto* ms = mp.getSubroutine(); ms && std::find(subs.begin(), subs.end(), ms) == subs.end())
                subs.push_back(ms);
        for (auto* mptr : subs) {
            auto& m = *mptr;
            if (m.subroutineKind != slang::ast::SubroutineKind::Function)
                continue;
            auto* sx = m.getSyntax();
            if (!sx || sx->kind != slang::syntax::SyntaxKind::FunctionDeclaration)
                continue;
            auto& fd = sx->as<slang::syntax::FunctionDeclarationSyntax>();
            if (!fd.prototype || fd.prototype->name->kind != slang::syntax::SyntaxKind::ScopedName)
                continue;
            lawTrace(521, "§ pkgOutOfBlockRet521", std::string(ct.name) + "::" + std::string(m.name));
            takeReturns(m);
        }
    }
    void handle(const slang::ast::GenericClassDefSymbol&) {}
    void handle(const slang::ast::CovergroupType&) {}
    void handle(const CallExpression& ce) {
        if (!ce.isSystemCall())
            out.push_back(&ce);
        visitDefault(ce);
    }
};
}  // namespace

// § varSelWriteClobbers559 — the value Surelog's evalFunc gives a continuous
// assignment's call whose function writes a select of a select of a local
// unpacked array (the model is Emu497's, run with the Surelog store rule; see
// the law at Emu497::clobber559). Empty when the body holds no such write,
// or when the model does not reach a value: the caller then keeps its own
// behaviour.
std::optional<slang::SVInt> varSelClobberValue559(const Expression& e0) {
    if (!Emu497::clobberOn559())
        return std::nullopt;
    auto& e = stripImplicitConv(e0);
    if (e.kind != ExpressionKind::Call || e.as<CallExpression>().isSystemCall())
        return std::nullopt;
    auto& call = e.as<CallExpression>();
    auto* sp = std::get_if<const SubroutineSymbol*>(&call.subroutine);
    if (!sp || !*sp || (*sp)->subroutineKind != slang::ast::SubroutineKind::Function ||
        !(*sp)->returnValVar)
        return std::nullopt;
    auto& sub = **sp;
    bool has = false, calls = false;
    body557(sub).visit(makeVisitor(
        [&](auto& v, const slang::ast::AssignmentExpression& ax) {
            const Expression* b = &stripImplicitConv(ax.left());
            int depth = 0;
            while (b->kind == ExpressionKind::ElementSelect) {
                b = &stripImplicitConv(b->as<slang::ast::ElementSelectExpression>().value());
                ++depth;
            }
            if (depth >= 2 && Emu497::arr559(*b, sub))
                has = true;
            v.visitDefault(ax);
        },
        [&](auto& v, const CallExpression& ce) {
            calls = true;
            v.visitDefault(ce);
        }));
    if (!has || calls)
        return std::nullopt;
    auto& memo = varSelClobberMemo559();
    if (auto it = memo.find(&call); it != memo.end())
        return it->second;
    Emu497 emu;
    emu.clobber559 = true;
    emu.stamp = [](const Expression&, const slang::ast::Symbol* who, int) { return who; };
    emu.stamped = [](const Expression&) -> const slang::ast::Symbol* { return nullptr; };
    emu.runCall(call, nullptr);
    std::optional<slang::SVInt> r = emu.lastRet559;
    if (r) {
        auto& rt = sub.getReturnType();
        if (!rt.isIntegral() || rt.getBitWidth() > 64)
            r.reset();
        else
            r = r->resize((bitwidth_t)rt.getBitWidth());
    }
    lawTrace(559, "§ varSelWriteClobbers559",
             std::string(sub.name) + (r ? " value " + r->toString() : " abstains"));
    memo[&call] = r;
    return r;
}

void UhdmExporter::stampEvalFuncLocals497(UHDM::design* d) {
    const bool lit497 = lawOn(497, "R11U497_EVALLOCAL_OFF");
    const bool fold497 = lawOn(497, "R11U497_FOLDRETTS_OFF");
    const bool law515 = lawOn(515, "R11U515_PARAMFOLDTS_OFF");
    if (!d || (!lit497 && !fold497 && !law515))
        return;
    using Key = std::tuple<std::string, uint32_t, uint32_t, uint32_t, uint32_t>;
    // literal span -> (1 when stored as the return value, whose type it carries)
    std::map<Key, std::pair<int, const slang::ast::Symbol*>> keys;
    std::vector<const CallExpression*> calls;
    std::vector<std::pair<const slang::ast::AssignmentExpression*, const CallExpression*>> cas;
    std::map<const CallExpression*, const Expression*> rootOf;
    std::map<const Expression*, std::vector<const CallExpression*>> rootCalls;
    std::vector<std::pair<const slang::ast::ParameterSymbol*, const CallExpression*>> pas515;
    std::vector<std::pair<const slang::ast::ParameterSymbol*, const CallExpression*>> pasT519;
    const bool law519t = lawOn(519, "R11U519_TYPEDPARAMTS_OFF");
    std::vector<std::pair<const slang::ast::ParameterSymbol*, const slang::ast::ParameterSymbol*>>
        ov718;
    std::set<const Expression*> paramRoots521;
    std::set<const CallExpression*> pkgRet521;
    bool pkgRun521 = false;
    // § paramActInstVal521: the calls of a module's declared range or
    // generate header (bound again below)
    std::set<const CallExpression*> synCalls521;
    // § paramRootCondReads575 verifier fix: the typedef dimension calls whose
    // conditions keep parameters off
    std::set<const CallExpression*> synNoPar575;
    std::set<const Expression*> defpRoots575;
    {
        Trig497 t(calls);
        comp.getRoot().visit(t);
        cas = std::move(t.cas);
        pas515 = std::move(t.pas);
        pasT519 = std::move(t.pasT519);
        ov718 = std::move(t.ov718);
        rootOf = std::move(t.rootOf);
        paramRoots521 = std::move(t.paramRoots);
        defpRoots575 = std::move(t.defpRoots575);
        pkgRet521 = std::move(t.pkgRet521);
        rootCalls = std::move(t.rootCalls);
        calls.erase(std::remove_if(calls.begin(), calls.end(),
                                   [&](const CallExpression* c) { return t.blocked.count(c); }),
                    calls.end());
        for (auto& [sx, sc] : t.syn) {
            slang::ast::ASTContext cx(*sc, slang::ast::LookupLocation::max);
            auto& e = slang::ast::Expression::bind(*sx, cx);
            const bool inst521 = sc->asSymbol().kind == SymbolKind::InstanceBody &&
                                 !Trig497::readsDefparam521(e, *sc);
            const bool noPar575 = t.synNoParam575(sx, sc) || Trig497::defparamBody575(*sc);
            e.visit(makeVisitor([&](auto& v, const CallExpression& ce) {
                if (!ce.isSystemCall() && topReach497(e, ce)) {
                    calls.push_back(&ce);
                    if (noPar575)
                        synNoPar575.insert(&ce);
                    if (inst521)
                        synCalls521.insert(&ce);
                }
                v.visitDefault(ce);
            }));
        }
    }
    if (calls.empty())
        return;
    // verifier fix R11V497_INCLDEF_OFF — a key is a SPAN, and one span is
    // shared by every copy of a function written once and compiled in
    // several definitions (an `include`d file): only the definition whose
    // function the run evaluated is stamped (golden v11u497 k25: ma's f, whose
    // call is a continuous assignment, is stamped; mb's, called from
    // always_comb, stays bare).  The definition is the slang scope's
    // instance-body definition, package or compilation unit, against the
    // listing owner's definition name.
    static const bool incl497 = fixOn(497, "R11V497_INCLDEF_OFF");
    auto symDef = [](const slang::ast::Symbol* sym) -> std::string {
        for (auto* sc = sym ? sym->getParentScope() : nullptr; sc;
             sc = sc->asSymbol().getParentScope()) {
            auto& ss = sc->asSymbol();
            if (ss.kind == SymbolKind::InstanceBody)
                return std::string(ss.as<slang::ast::InstanceBodySymbol>().getDefinition().name);
            if (ss.kind == SymbolKind::Package)
                return std::string(ss.name);
            if (ss.kind == SymbolKind::CompilationUnit || ss.kind == SymbolKind::Root)
                return "$unit";
        }
        return "";
    };
    // the definitions whose evaluated function stored each literal
    std::map<Key, std::set<std::string>> keyDefs;
    // R11V521_IMPCLONE_OFF: the keys a package-return run stamped
    std::set<Key> keyPkgRun521;
    // § paramRunFillFullWidth601 (R11U601_PARAMRUNFILL_OFF): the keys a run a
    // parameter initializer started stamped, with the variable it stamped
    static const bool paramRun601 = lawOn(601, "R11U601_PARAMRUNFILL_OFF");
    std::map<Key, const slang::ast::Symbol*> keyParamRun601;
    // § typedParamRetLitSize646: the literal a typed parameter's fold resized
    // in place, with the width (-1: two parameters disagree, abstain)
    std::map<Key, int> size646;
    std::map<Key, std::pair<const void*, slang::SourceLocation>> sizeAt646;
    // the typed parameters (declaration key, scope path) whose call returned
    // a body literal: § typedParamRetLitSize646's typespec clause
    std::set<std::pair<Key, std::string>> litT646;
    // R11V521_IMPCLONE_OFF: package name -> the packages it wildcard-imports
    std::map<std::string, std::set<std::string>> wildImports521;
    for (auto* pk : comp.getPackages())
        for (auto& m : pk->members())
            if (m.kind == SymbolKind::WildcardImport)
                if (auto* ip = m.as<slang::ast::WildcardImportSymbol>().getPackage())
                    wildImports521[std::string(pk->name)].insert(std::string(ip->name));
    Emu497 emu;
    // § qualStampSelLhsAbstains712v: the subroutines called as the whole
    // right side of a continuous assignment whose left side is a select
    for (auto* ce712 : calls) {
        auto* sp712 = std::get_if<const SubroutineSymbol*>(&ce712->subroutine);
        if (!sp712 || !*sp712 || !ce712->syntax)
            continue;
        const slang::syntax::SyntaxNode* as712 = ce712->syntax->parent;
        if (!as712 || as712->kind != slang::syntax::SyntaxKind::AssignmentExpression)
            continue;
        auto& be712 = as712->as<slang::syntax::BinaryExpressionSyntax>();
        // `a[0]`, `a[31:0]`, `a[i]` parse as a name with a select
        if (be712.right != ce712->syntax ||
            (be712.left->kind != slang::syntax::SyntaxKind::IdentifierSelectName &&
             be712.left->kind != slang::syntax::SyntaxKind::ElementSelectExpression))
            continue;
        if (as712->parent && as712->parent->kind == slang::syntax::SyntaxKind::ContinuousAssign &&
            (*sp712)->getSyntax()) {
            emu.selLhsSubs712v.insert((*sp712)->getSyntax());
            lawTrace(712, "§ qualStampSelLhsAbstains712v", std::string((*sp712)->name));
        }
    }
    // § evalFuncPatElemTs537: the keys whose literal is a pattern operand
    // (applied wherever the literal stands)
    std::set<Key> keys537;
    emu.defParam = [this](const slang::ast::Symbol& sym, uint64_t& out) {
        return srlgDefaultParamValue8(sym, out);
    };
    emu.stamp = [&](const Expression& e, const slang::ast::Symbol* who,
                    int ret) -> const slang::ast::Symbol* {
        std::string f;
        uint32_t k[4];
        locKey497(e.sourceRange, f, k);
        if (!k[0])
            return who;
        if (incl497)
            keyDefs[Key{f, k[0], k[1], k[2], k[3]}].insert(symDef(who));
        if (pkgRun521)
            keyPkgRun521.insert(Key{f, k[0], k[1], k[2], k[3]});
        // § paramRunFillFullWidth601: the symbol a PARAMETER's run stamped
        // the literal with (the first such run)
        if (emu.paramRoot521 && paramRun601)
            keyParamRun601.emplace(Key{f, k[0], k[1], k[2], k[3]}, who);
        if (emu.mark537)
            keys537.insert(Key{f, k[0], k[1], k[2], k[3]});
        return keys.emplace(Key{f, k[0], k[1], k[2], k[3]}, std::make_pair(ret, who))
            .first->second.second;
    };
    emu.stamped = [&](const Expression& e) -> const slang::ast::Symbol* {
        std::string f;
        uint32_t k[4];
        locKey497(e.sourceRange, f, k);
        if (!k[0])
            return nullptr;
        auto it = keys.find(Key{f, k[0], k[1], k[2], k[3]});
        return it == keys.end() ? nullptr : it->second.second;
    };
    // § evalFuncFoldRetTs497 — per continuous assignment span, the declared
    // type the folded call's returned constant carries
    std::map<Key, std::pair<const SubroutineSymbol*, const slang::ast::Symbol*>> folds;
    // § evalFuncSelBinForm553 — the continuous assignments whose folded call
    // returned a BIN-form constant
    std::map<Key, int> binFolds553;
    // § paramFoldRetTs515 — per untyped parameter (its name's location), the
    // declared type its folded call's returned constant carries
    std::map<Key, std::pair<const SubroutineSymbol*, const slang::ast::Symbol*>> folds515;
    // § typedParamFoldTs519 — per typed parameter and elaborated scope, the
    // declared type its folded call's returned constant carries
    std::map<std::pair<Key, std::string>,
             std::pair<const SubroutineSymbol*, const slang::ast::Symbol*>>
        foldsT519;
    // § foldReadTsAbstain718v: the typed parameters (location, scope) whose
    // value typespec Surelog's setRange rewrites (read718v below)
    std::set<std::pair<Key, std::string>> read718v;
    // § paramFoldSelBin575 — per parameter (its name's location) and
    // elaborated scope, the BIN width of the folded call's returned constant
    static const bool bin575 = lawOn(575, "R11U575_PARAMBIN_OFF");
    std::map<std::pair<Key, std::string>, int> binPa575;
    // § paramFoldRetTs515 instPath (v11u515) — the same fold per elaborated
    // scope: instances of one definition share the parameter's location, and
    // the value one instance folded is not another's (an override replaces
    // it; a width parameter re-sizes it).  R11V515_INSTPATH_OFF.
    const bool path515v = fixOn(515, "R11V515_INSTPATH_OFF");
    std::map<std::pair<Key, std::string>,
             std::pair<const SubroutineSymbol*, const slang::ast::Symbol*>>
        foldsAt515;
    auto scopePath515 = [](const slang::ast::ParameterSymbol& p) -> std::string {
        auto* sc = p.getParentScope();
        if (!sc)
            return {};
        auto& ss = sc->asSymbol();
        if (ss.kind == SymbolKind::InstanceBody) {
            auto* pi = ss.as<slang::ast::InstanceBodySymbol>().parentInstance;
            return pi ? "work@" + pi->getHierarchicalPath() : std::string();
        }
        if (ss.kind == SymbolKind::GenerateBlock)
            return "work@" + ss.getHierarchicalPath();
        return {};
    };
    // A root's calls run in evaluation order (arguments first), and a root
    // whose call failed runs no later call (R11V497_CALLFAIL_OFF).
    std::set<const CallExpression*> inCalls(calls.begin(), calls.end());
    std::set<const Expression*> doneRoot;
    std::vector<const CallExpression*> order;
    for (auto* ce : calls) {
        auto rit = rootOf.find(ce);
        if (!Emu497::callFailOn() || rit == rootOf.end()) {
            order.push_back(ce);
            continue;
        }
        if (!doneRoot.insert(rit->second).second)
            continue;
        for (auto* pc : rootCalls[rit->second])
            if (inCalls.count(pc))
                order.push_back(pc);
    }
    std::set<const Expression*> failedRoot;
    for (auto* ce : order) {
        auto rit = rootOf.find(ce);
        const Expression* root =
            (Emu497::callFailOn() && rit != rootOf.end()) ? rit->second : nullptr;
        if (root && failedRoot.count(root))
            continue;
        // § paramActInstVal521 (r11u521, R11U521_PARAMACT_OFF) — A CALL IN A
        // PARAMETER'S INITIALIZER RUNS WITH THE INSTANCE'S VALUES.  Surelog
        // reduces a parameter's value per instance (CompileHelper::EvalFunc,
        // third_party/Surelog/src/DesignCompile/EvalFunc.cpp:48-85, whose
        // getValue functor reads the instance, Reduce::Yes); evalFunc's "set
        // args" loop reduces each actual in that instance
        // (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:8427-8470),
        // so a parameter actual declared by an expression (`R = A / B`,
        // `R = P * 2`) or an operation over parameters (`f(A / B)`) holds its
        // value, an override's included, and the body runs and is stamped
        // (golden tools/probe/r11u521repro/cases/PA a01 a03 a04 a06 a09 a10
        // a11 a15 a17; uhdm2rtlil asym_ram_sdp_*, Surelog
        // BlockingAssignRewrite: `res = 0` of `log2(RATIO)`).  The same holds
        // for a module's declared range and generate header (a12 a13).
        // R11V497_PARAMACT_OFF's definition-literal rule stays for a
        // continuous assignment (a02, v11u497 h09-h12 k24 k51); a generate
        // block's parameter abstains (a16: golden types the stamp with
        // another typespec).
        {
            static const bool on521 = lawOn(521, "R11U521_PARAMACT_OFF");
            auto rp = rootOf.find(ce);
            emu.paramRoot521 = on521 && ((rp != rootOf.end() && paramRoots521.count(rp->second)) ||
                                         synCalls521.count(ce));
            if (emu.paramRoot521)
                lawTrace(521, "§ paramActInstVal521", std::string(ce->getSubroutineName()));
            emu.condSkip575 = synNoPar575.count(ce) > 0 ||
                              (rp != rootOf.end() && defpRoots575.count(rp->second));
        }
        pkgRun521 = pkgRet521.count(ce) > 0;
        emu.recSteps521 = 0;   // R11V521_RECBUDGET_OFF: a root call's own budget
        if (emu.runCall(*ce, nullptr) && root)
            failedRoot.insert(root);
        pkgRun521 = false;
        if (law515)
            for (auto& [ps, c] : pas515)
                if (c == ce) {
                    auto it = emu.retOwner.find(ce);
                    auto* sp = std::get_if<const SubroutineSymbol*>(&ce->subroutine);
                    if (it == emu.retOwner.end() || !it->second || !sp || !*sp)
                        continue;
                    uint32_t l = 0, cc = 0;
                    locLineCol(ps->location, l, cc);
                    folds515.emplace(Key{fullFilePath(ps->location), l, cc, 0, 0},
                                     std::make_pair(*sp, it->second));
                    if (path515v)
                        foldsAt515.emplace(
                            std::make_pair(Key{fullFilePath(ps->location), l, cc, 0, 0},
                                           scopePath515(*ps)),
                            std::make_pair(*sp, it->second));
                }
        if (law519t)
            for (auto& [ps, c] : pasT519)
                if (c == ce) {
                    auto it = emu.retOwner.find(ce);
                    auto* sp = std::get_if<const SubroutineSymbol*>(&ce->subroutine);
                    if (it == emu.retOwner.end() || !it->second || !sp || !*sp)
                        continue;
                    uint32_t l = 0, cc = 0;
                    locLineCol(ps->location, l, cc);
                    foldsT519.emplace(std::make_pair(Key{fullFilePath(ps->location), l, cc, 0, 0},
                                                     scopePath515(*ps)),
                                      std::make_pair(*sp, it->second));
                    // § foldReadTsAbstain718v (v11u718, R11V718_READTS_OFF;
                    // grid tools/probe/v11u718repro/cases/R, cases tests/
                    // probe/v11u718repro/cases/R) — A TYPED VECTOR PARAMETER
                    // SURELOG RESOLVES BY NAME (a select of it in a range
                    // bound, a dimension, a generate condition, a loop
                    // bound, a case-generate, a generate-scope assign; a
                    // whole-name assign) HAS ITS VALUE'S TYPESPEC REWRITTEN
                    // BY CompileHelper::setRange to a bare unlocated logic
                    // typespec, so foldBindsLocalTdClone718's clone is not
                    // what golden binds there: the clone law abstains.  The
                    // read is the base's readFold9 (ParamEmit.cpp,
                    // paramNameIsRead || paramCaFoldRead, a module
                    // parameter): golden R r01 (`logic [BASE[1:0]:0] t`:
                    // bare) against r02 (`logic [BASE:0] t`: the clone);
                    // r03 (`if (BASE[1])`: bare) against r04 (`if (BASE ==
                    // 3)`: the clone); r05 a for-generate bound, r06 an
                    // unpacked dimension, r07 a case-generate, r08 a
                    // generate-scope assign, r12 the master's n04 alike.  An
                    // untyped parameter (no declared range, r11) keeps the
                    // clone in golden and is not recorded here.  The bare
                    // typespec golden binds is not written for a parameter
                    // of a NAMED typedef (the base's setRange gate abstains
                    // there): those cells keep the base's bytes, residues.
                    // Narrower than golden (the base's read over-fires): a
                    // select in another parameter's initializer (r10, r14:
                    // golden keeps the clone) abstains too, a gap.
                    if (fixOn(718, "R11V718_READTS_OFF") && ps->getParentScope() &&
                        ps->getParentScope()->asSymbol().kind != SymbolKind::Package &&
                        ps->getType().getCanonicalType().isPackedArray() &&
                        (paramNameIsRead(*ps) || paramCaFoldRead(*ps)))
                        read718v.insert(std::make_pair(Key{fullFilePath(ps->location), l, cc, 0, 0},
                                                       scopePath515(*ps)));
                }
        // § typedParamRetLitSize646 (r11u646, R11U646_RETLITSIZE_OFF; grid
        // tools/probe/r11u646repro/cases/RL, cases tests/probe/r11u646repro/
        // cases/RL) — A TYPED PARAMETER'S FOLD RESIZES THE BODY LITERAL ITS
        // CALL RETURNED.  evalFunc hands back the constant the return
        // variable holds without a copy for a non-logic return type (UHDM
        // templates/ExprEval.cpp:9109-9206, `return (expr *)p->Rhs()`), and
        // for `return 2;` or `b = 2; ... return b;` that constant is the
        // body's own literal (reduceExpr returns a constant as itself,
        // setValueInInstance stores it, :7787-7810 copy only for `+= -= *=
        // /=`).  DesignElaboration then sizes the parameter's value IN PLACE
        // (third_party/Surelog/src/DesignCompile/DesignElaboration.cpp:2891-
        // 2896, CompileHelper::adjustSize without uniquify, CompileHelper.cpp:
        // 4600-4613: a UINT constant takes the declared type's width, its
        // value masked to it), so the function's definition listing shows the
        // literal at the parameter's width: `localparam int P = f()` 32,
        // `localparam logic [7:0] P = f()` 8.  An untyped parameter is not
        // sized (no adjustSize), a continuous assignment's fold neither; a
        // literal the run copied (`a += b; return a;`) or replaced by an
        // operation keeps 64.  Only an unsized decimal literal (UINT) is
        // modelled; a literal two parameters resize to different widths
        // abstains.
        if (Emu497::retLitOn646())
            for (auto& [ps, c] : pasT519)
                if (c == ce) {
                    auto it = emu.retLit646.find(ce);
                    if (it == emu.retLit646.end() || !it->second)
                        continue;
                    auto& l646 = *it->second;
                    if (l646.kind != ExpressionKind::IntegerLiteral ||
                        !l646.as<slang::ast::IntegerLiteral>().isDeclaredUnsized ||
                        !l646.syntax ||
                        l646.syntax->kind != slang::syntax::SyntaxKind::IntegerLiteralExpression)
                        continue;
                    auto& pt = ps->getType();
                    if (!pt.isIntegral() || pt.getBitWidth() == 0 || pt.getBitWidth() > 64)
                        continue;
                    // a PACKAGE parameter abstains: golden's value there is
                    // the literal object itself, moved under the param_assign
                    // (residue RL/rl11_pkg), a form not written here
                    if (auto* psc646 = ps->getParentScope();
                        !psc646 || psc646->asSymbol().kind == SymbolKind::Package)
                        continue;
                    // a logic_typespec return (`logic`, `reg`, an implicit
                    // `function [7:0]`) is cloned by evalFunc before it is
                    // handed back (ExprEval.cpp:9150-9156): the literal stays
                    // (golden RL/rl19_logic_ret)
                    auto* sp646 = std::get_if<const SubroutineSymbol*>(&ce->subroutine);
                    if (!sp646 || !*sp646)
                        continue;
                    auto& rt646 = (*sp646)->getReturnType();
                    if (!rt646.isPredefinedInteger() && rt646.isFourState())
                        continue;
                    std::string f;
                    uint32_t k[4];
                    locKey497(l646.sourceRange, f, k);
                    if (!k[0])
                        continue;
                    const int w = (int)pt.getBitWidth();
                    // adjustSize runs once per parameter, in declaration
                    // order, on the one shared literal: the LAST declared
                    // parameter of a scope leaves its width (golden RL rl09
                    // `int P; logic [7:0] Q` 8, rl21 swapped 32); parameters
                    // of different scopes, whose elaboration order this
                    // replay does not model, abstain when they disagree
                    auto [sit, fresh] = size646.emplace(Key{f, k[0], k[1], k[2], k[3]}, w);
                    auto [oit, ofresh] = sizeAt646.emplace(
                        Key{f, k[0], k[1], k[2], k[3]},
                        std::make_pair((const void*)ps->getParentScope(), ps->location));
                    if (!fresh && sit->second != w) {
                        if (sit->second > 0 && !ofresh &&
                            oit->second.first == (const void*)ps->getParentScope()) {
                            if (oit->second.second < ps->location) {
                                sit->second = w;
                                oit->second.second = ps->location;
                            }
                        }
                        else
                            sit->second = -1;
                    }
                    else if (!ofresh && oit->second.first == (const void*)ps->getParentScope() &&
                             oit->second.second < ps->location)
                        oit->second.second = ps->location;
                    {
                        uint32_t l = 0, cc = 0;
                        locLineCol(ps->location, l, cc);
                        litT646.insert(std::make_pair(Key{fullFilePath(ps->location), l, cc, 0, 0},
                                                      scopePath515(*ps)));
                    }
                    lawTrace(646, "§ typedParamRetLitSize646",
                             std::string(ps->name) + " w=" + std::to_string(w));
                }
        if (bin575 && Emu497::selBinOn553() && emu.retBin553.count(ce))
            for (auto* pv : {&pas515, &pasT519})
                for (auto& [ps, c] : *pv)
                    if (c == ce) {
                        uint32_t l = 0, cc = 0;
                        locLineCol(ps->location, l, cc);
                        binPa575.emplace(std::make_pair(Key{fullFilePath(ps->location), l, cc, 0, 0},
                                                        scopePath515(*ps)),
                                         emu.retBin553[ce]);
                    }
        for (auto& [ae, c] : cas)
            if (c == ce) {
                auto it = emu.retOwner.find(ce);
                auto* sp = std::get_if<const SubroutineSymbol*>(&ce->subroutine);
                if (it == emu.retOwner.end() || !it->second || !sp || !*sp)
                    continue;
                std::string f;
                uint32_t k[4];
                locKey497(ae->sourceRange, f, k);
                if (k[0])
                    folds.emplace(Key{f, k[0], k[1], k[2], k[3]},
                                  std::make_pair(*sp, it->second));
                if (k[0] && emu.retBin553.count(ce))
                    binFolds553.emplace(Key{f, k[0], k[1], k[2], k[3]}, emu.retBin553[ce]);
            }
    }
    // § binNameFollows718 (r11u718, R11U718_BINNAME_OFF; grid
    // tools/probe/r11u718repro/cases/H, cases tests/probe/r11u718repro/
    // cases/H) — A PARAMETER WHOSE VALUE IS THE BARE NAME OF A PARAMETER
    // HOLDING THE BIN CONSTANT OF paramFoldSelBin575 TAKES THAT BIN FORM.
    // Surelog reduces the name `X` to X's value object, the BIN constant the
    // select write left (ExprEval::setValueInInstance, UHDM templates/
    // ExprEval.cpp:7600-7606), and the parameter keeps a copy of it: golden
    // H h01 (`.P(X)`, X folded from `r[i] = ...`: the child's P is
    // `4'b0111`, BIN, and its `assign o = P` shares it,
    // binParamContShares710) against h02 (X folded from a whole write:
    // UINT, equal on the base); h01 against h10 (`.P(X + 0)`, an operation:
    // UINT, equal on the base); an own initializer alike (h17 `localparam
    // Y = X` and the child of `.P(Y)`, h16 `parameter Q = P` in the
    // child); a wider child (h04: the BIN width stays 4), an untyped child
    // (h05), a `parameter` X (h14), two and three instances (h06, h12), a
    // relay to a grandchild (h07), a generate-for and a generate-if of
    // instances (h08, h13), an 8-bit value (h18).  Abstains: a parameter
    // narrower than the value (h11: golden's decompile is the bare bits),
    // a call written in the override itself (h09, not a name).  The
    // parameter's entry joins binPa575, whose rewrite (and
    // binParamContShares710 in its scope) does the rest; a name of a name
    // follows by a fixpoint.
    std::set<std::pair<Key, std::string>> keys718;
    if (bin575 && lawOn(718, "R11U718_BINNAME_OFF") && !binPa575.empty()) {
        auto keyAt718 = [&](const slang::ast::ParameterSymbol& ps) {
            uint32_t l = 0, cc = 0;
            locLineCol(ps.location, l, cc);
            return std::make_pair(Key{fullFilePath(ps.location), l, cc, 0, 0},
                                  scopePath515(ps));
        };
        for (bool grew = true; grew;) {
            grew = false;
            for (auto& [cp, pp] : ov718) {
                auto at = binPa575.find(keyAt718(*pp));
                if (at == binPa575.end())
                    continue;
                if (binPa575.emplace(keyAt718(*cp), at->second).second) {
                    grew = true;
                    keys718.insert(keyAt718(*cp));
                    lawTrace(718, "§ binNameFollows718", std::string(cp->name));
                }
            }
        }
    }
    if (keys.empty() && folds.empty() && folds515.empty() && foldsT519.empty() &&
        binPa575.empty())
        return;
    auto keyOf = [](const UHDM::any* o) {
        return Key{std::string(o->VpiFile()), o->VpiLineNo(), o->VpiColumnNo(),
                   o->VpiEndLineNo(), o->VpiEndColumnNo()};
    };
    auto tsOfVar = [](const UHDM::any* v) -> const UHDM::typespec* {
        if (!v)
            return nullptr;
        if (auto* vv = any_cast<const UHDM::variables*>(v))
            return vv->Typespec() ? vv->Typespec()->Actual_typespec() : nullptr;
        if (v->UhdmType() == UHDM::uhdmio_decl) {
            auto* io = (const UHDM::io_decl*)v;
            return io->Typespec() ? io->Typespec()->Actual_typespec() : nullptr;
        }
        return nullptr;
    };
    // § evalFuncPatElemTs537: the name of the subroutine a stamp's owner lives in
    auto sub537 = [](const slang::ast::Symbol* who) -> std::string_view {
        for (auto* sc = who ? who->getParentScope() : nullptr; sc;
             sc = sc->asSymbol().getParentScope())
            if (sc->asSymbol().kind == SymbolKind::Subroutine)
                return sc->asSymbol().name;
        return {};
    };
    int n497 = 0;
    // § evalFuncUnsizedFill516 (r11u516, R11U516_UNSIZEDFILL_OFF) — THE
    // UNSIZED LITERAL A RUN STORES IS WIDENED TO ITS VARIABLE.  The same
    // `ExprEval::setValueInInstance` arm that stamps the literal
    // (third_party/Surelog/third_party/UHDM/templates/ExprEval.cpp:7849-7874)
    // first rewrites a `vpiBinaryConst` of size -1 (`'0`, `'1`) in place:
    // `size = ExprEval::size(lhsexp)` (the declared variable, else
    // local_vars[lhs]'s typespec), `bval` = that many `1` when the value is
    // non-zero, else `NumUtils::toBinary(size, 0)`; `VpiValue("BIN:" + bval)`,
    // `VpiDecompile(bval)`, `VpiSize(size)`.  `c` is the body's own literal, so
    // the definition listing carries the widened constant: golden grid
    // tools/probe/r11u516repro/cases/U u01 u02 u06 u07 u09 u10 (`logic [7:0]
    // r = '0;` -> BIN:00000000 size 8, `int t = '1;` -> 32 ones, a packed
    // struct -> its width, a run with an unvalued formal too); a function no
    // run reaches keeps `'0` at size -1 (u05).  `'x`/`'z` take the untyped
    // arm and are not rewritten (u08).  The return statement's literal is
    // § retUnbasedSizing's (StmtEmit.cpp).  Abstains on a variable whose type
    // has no fixed integral width.
    static const bool fill516 = lawOn(516, "R11U516_UNSIZEDFILL_OFF");
    auto fill = [&](UHDM::constant* c) {
        if (!fill516 || c->VpiSize() != -1 || c->VpiConstType() != vpiBinaryConst)
            return;
        auto it = keys.find(keyOf(c));
        if (it == keys.end() || !it->second.second)
            return;
        auto* who = it->second.second;
        if (!who->isValue())
            return;
        auto& t = who->as<slang::ast::ValueSymbol>().getType();
        if (!t.isIntegral() || t.getBitWidth() == 0)
            return;
        std::string_view v = c->VpiValue();
        if (v != "BIN:0" && v != "BIN:1")
            return;
        // `ExprEval::size` reads the declared range through the evaluator's
        // placeholder scope, which holds a parameter only as the value its
        // param_assign was written with: a bound over a parameter whose
        // value is not a literal (`localparam int PW = $clog2(D) + 1;
        // logic [PW-1:0] r; r = '0;`) does not size, and the rewrite runs at
        // width 1 (golden u12, uhdm2rtlil func_downward_loop); a literal-valued
        // parameter sizes (u11, u13).
        size_t w = (size_t)t.getBitWidth();
        // § paramRunFillFullWidth601 (r11u601, R11U601_PARAMRUNFILL_OFF) — A
        // RUN A PARAMETER'S INITIALIZER STARTS SIZES THE FILL AT THE
        // VARIABLE'S WIDTH IN THE INSTANCE, WHATEVER FORM THE RANGE'S
        // PARAMETERS ARE WRITTEN IN.  The rewrite's `ExprEval::size(lhsexp,
        // ..., inst, ...)` (UHDM templates/ExprEval.cpp:7991-8016) reads the
        // range in the `inst` the run was given: a parameter's reduction
        // (Surelog EvalFunc.cpp, § paramActInstVal521) hands it the
        // elaborated instance, where every parameter holds its value, so the
        // literal-form scan below (measured on continuous-assignment runs,
        // which read the definition's placeholder) does not apply.  Golden
        // tools/probe/r11u601repro/cases/PR: a definition localparam `M = N *
        // 1`, a based `M = 32'd3`, a header default `1 + 2` or `32'd3`, an
        // override by a parameter, an expression or a sized literal, a
        // package function's `2 * 6` / `32'd12` all size at the instance's
        // width; the same function called only from a continuous assignment
        // keeps width 1 (pair p09 / q09).  The first parameter run's variable
        // gives the width (two overrides: the first instance, p02 / p03).
        if (auto pr = keyParamRun601.find(keyOf(c)); pr != keyParamRun601.end() && pr->second &&
                                                      pr->second->isValue()) {
            auto& pt = pr->second->as<slang::ast::ValueSymbol>().getType();
            if (pt.isIntegral() && pt.getBitWidth() > 0) {
                w = (size_t)pt.getBitWidth();
                std::string b(w, v == "BIN:1" ? '1' : '0');
                c->VpiValue("BIN:" + b);
                c->VpiDecompile(b);
                c->VpiSize((int)w);
                lawTrace(601, "§ paramRunFillFullWidth601",
                         std::string(c->VpiFile()) + ":" + std::to_string(c->VpiLineNo()) + ":" +
                             std::to_string(c->VpiColumnNo()) + " w=" + std::to_string(w));
                return;
            }
        }
        if (auto dt = who->getDeclaredType())
            if (auto ts = dt->getTypeSyntax())
                if (auto* sc = who->getParentScope()) {
                    bool unsized = false, overridden = false;
                    static const bool basedFix516 = lawFixOn(516, "R11V516_BASEDLIT_OFF");
                    static const bool overFix516 = lawFixOn(516, "R11V516_OVERRIDE_OFF");
                    std::function<void(const slang::syntax::SyntaxNode&)> scan =
                        [&](const slang::syntax::SyntaxNode& n) {
                            for (uint32_t i = 0; i < n.getChildCount(); i++) {
                                if (auto* ch = n.childNode(i)) {
                                    scan(*ch);
                                    continue;
                                }
                                auto tk = n.childToken(i);
                                if (tk.kind != slang::parsing::TokenKind::Identifier)
                                    continue;
                                auto* ls = sc->lookupName(tk.valueText());
                                if (ls && ls->kind == SymbolKind::Parameter) {
                                    auto* in = ls->as<slang::ast::ParameterSymbol>().getInitializer();
                                    if (!in || stripImplicitConv(*in).kind !=
                                                   ExpressionKind::IntegerLiteral) {
                                        if (!pkgParamFold601(*ls))
                                            unsized = true;
                                    }
                                    // verifier fix R11V516_BASEDLIT_OFF — only
                                    // a plain decimal literal sizes: a based
                                    // or sized one (`'d12`, `4'hc`, `12'd12`,
                                    // `32'sd12`, `int W = 32'd12`) runs at
                                    // width 1 (golden v11u516 W w01-w04 w06
                                    // w07 w09 w12, A a29; `12`, `(12)`,
                                    // `logic [7:0] W = 12` size: w05 w08 w10)
                                    else if (basedFix516) {
                                        auto& il = stripImplicitConv(*in);
                                        const slang::syntax::SyntaxNode* sx = il.syntax;
                                        while (sx && sx->kind == slang::syntax::SyntaxKind::ParenthesizedExpression)
                                            sx = sx->as<slang::syntax::ParenthesizedExpressionSyntax>().expression;
                                        if (!sx || sx->kind !=
                                                       slang::syntax::SyntaxKind::IntegerLiteralExpression)
                                            unsized = true;
                                    }
                                    // verifier fix R11V516_OVERRIDE_OFF — the
                                    // placeholder holds the DEFAULT value, so
                                    // an overridden parameter's instance type
                                    // is not the width the run sizes at
                                    // (golden v11u516 A a20: 8, not the
                                    // override's 16): abstain
                                    if (overFix516 && isOverriddenParam(*ls) &&
                                        !paramInitCallsSub516(*who))
                                        overridden = true;
                                }
                            }
                        };
                    scan(*ts);
                    if (overridden)
                        return;
                    if (unsized)
                        w = 1;
                }
        std::string b(w, v == "BIN:1" ? '1' : '0');
        c->VpiValue("BIN:" + b);
        c->VpiDecompile(b);
        c->VpiSize((int)w);
        lawTrace(516, "§ evalFuncUnsizedFill516",
                 std::string(c->VpiFile()) + ":" + std::to_string(c->VpiLineNo()) + ":" +
                     std::to_string(c->VpiColumnNo()));
    };
    // R11V521_IMPCLONE_OFF: a clone's stamp carries the clone function's
    // full name (golden k09 k10: `q::f`)
    std::string clone521;
    auto put = [&](UHDM::any* c0, const UHDM::typespec* ts) {
        auto* c = (UHDM::constant*)c0;
        if (lit497 && ts)
            fill(c);
        // § typedParamRetLitSize646 — adjustSize's UINT arm on the literal
        if (lit497 && ts && !size646.empty())
            if (auto it = size646.find(keyOf(c));
                it != size646.end() && it->second > 0 &&
                c->VpiConstType() == vpiUIntConst && c->VpiSize() == 64) {
                std::string_view v = c->VpiValue();
                if (v.rfind("UINT:", 0) == 0) {
                    uint64_t uv = std::strtoull(std::string(v.substr(5)).c_str(), nullptr, 10);
                    if (it->second < 64)
                        uv &= ((uint64_t)1 << it->second) - 1;
                    c->VpiValue("UINT:" + std::to_string(uv));
                    c->VpiDecompile(std::to_string(uv));
                    c->VpiSize(it->second);
                    lawTrace(646, "§ typedParamRetLitSize646",
                             std::string(c->VpiFile()) + ":" + std::to_string(c->VpiLineNo()) +
                                 ":" + std::to_string(c->VpiColumnNo()) + " size " +
                                 std::to_string(it->second));
                }
            }
        if (!lit497 || !ts || c->Typespec())
            return;
        auto* rt = s.MakeRef_typespec();
        rt->VpiParent(c);
        rt->Actual_typespec(const_cast<UHDM::typespec*>(ts));
        if (!clone521.empty())
            rt->VpiFullName(clone521);
        c->Typespec(rt);
        ++n497;
        lawTrace(497, "§ evalFuncLocalLitTs497",
                 std::string(c->VpiFile()) + ":" + std::to_string(c->VpiLineNo()) + ":" +
                     std::to_string(c->VpiColumnNo()));
    };
    // A walk of ONE subroutine: an object whose parent chain leaves it is
    // marked visited on entry, so references (a ref_obj's actual, a call's
    // function) never pull the rest of the design in.
    struct W final : public UHDM::UhdmListener {
        const UHDM::any* root = nullptr;
        std::function<void(const UHDM::any*)> on;
        std::function<void(const UHDM::any*)> any;
        bool inside(const UHDM::any* o) const {
            for (int k = 0; o && k < 512; ++k, o = o->VpiParent())
                if (o == root)
                    return true;
            return false;
        }
        void enterAny(const UHDM::any* const o) override {
            if (!inside(o)) {
                visited.insert(o);
                return;
            }
            if (any)
                any(o);
        }
        void enterAssignment(const UHDM::assignment* const o) override {
            if (on)
                on(o);
        }
        void enterReturn_stmt(const UHDM::return_stmt* const o) override {
            if (on)
                on(o);
        }
    };
    auto tfDef = [](const UHDM::any* tf) -> std::string {
        auto strip = [](std::string_view n) {
            if (n.rfind("work@", 0) == 0)
                n.remove_prefix(5);
            return std::string(n);
        };
        for (const UHDM::any* o = tf ? tf->VpiParent() : nullptr; o; o = o->VpiParent()) {
            switch (o->UhdmType()) {
            case UHDM::uhdmmodule_inst:
            case UHDM::uhdminterface_inst:
            case UHDM::uhdmprogram:
            case UHDM::uhdmpackage: {
                auto* in = (const UHDM::instance*)o;
                return strip(!in->VpiDefName().empty() ? in->VpiDefName() : in->VpiName());
            }
            case UHDM::uhdmdesign:
                return "$unit";
            default:
                break;
            }
        }
        return "";
    };
    std::set<const UHDM::task_func*> done;
    // R11V521_IMPCLONE_OFF: the definition-view walk of an importing package
    // stamps only its clones of the imported functions
    bool cloneOnly521 = false;
    auto stampTf = [&](UHDM::task_func* tf) {
        if (!tf || !done.insert(tf).second)
            return;
        const std::string tfd = incl497 ? tfDef(tf) : std::string();
        // verifier fix R11V521_IMPCLONE_OFF (v11u521) — a package that
        // wildcard-imports the run's package holds Surelog's clone of the
        // imported function, and the clone carries the run's stamp too
        // (golden tools/probe/v11u521repro/cases/C k09 k10: `q::f`'s `t = 0`
        // typed int; Surelog MiniAmiq, SeqDriver: svaunit_pkg's clone of
        // uvm_pkg's uvm_leaf_scope, `bmatches = 0`)
        auto importsRun521 = [&](const Key& key, const std::set<std::string>& ds) {
            static const bool fix = lawFixOn(521, "R11V521_IMPCLONE_OFF");
            // only a run rooted in a package subroutine's return stamps the
            // clones (golden k12: a module's continuous assignment's run
            // leaves q's clone bare)
            if (!fix || !keyPkgRun521.count(key))
                return false;
            auto it = wildImports521.find(tfd);
            if (it == wildImports521.end())
                return false;
            for (auto& d : ds)
                if (it->second.count(d))
                    return true;
            return false;
        };
        W w;
        w.root = tf;
        auto byName = [&](const UHDM::any* o, std::string_view nm) -> const UHDM::typespec* {
            for (int k = 0; o && k < 512; ++k, o = o->VpiParent()) {
                const UHDM::VectorOfvariables* vars = nullptr;
                if (o->UhdmType() == UHDM::uhdmbegin)
                    vars = ((const UHDM::begin*)o)->Variables();
                else if (o->UhdmType() == UHDM::uhdmnamed_begin)
                    vars = ((const UHDM::named_begin*)o)->Variables();
                else if (o == tf) {
                    vars = tf->Variables();
                    if (auto* ios = tf->Io_decls())
                        for (auto* io : *ios)
                            if (io->VpiName() == nm)
                                return tsOfVar(io);
                }
                if (vars)
                    for (auto* v : *vars)
                        if (v->VpiName() == nm)
                            return tsOfVar(v);
                if (o == tf)
                    break;
            }
            return nullptr;
        };
        auto inside = [&](const UHDM::any* o) {
            for (int k = 0; o && k < 512; ++k, o = o->VpiParent())
                if (o == tf)
                    return true;
            return false;
        };
        // § forInitStampFirstOfName729 (r11u729, R11U729_FORINITFIRST_OFF;
        // row ParamUnpacked2DDefault, param_2d_unpacked_default_map: the
        // second `for (int unsigned i = 0; ...)` of build_map) -- evalFunc
        // EMPLACES a declared for-init variable's typespec into local_vars
        // under its NAME (ExprEval.cpp:8596-8616) and never removes it, and
        // the stamp of `i = 0` is local_vars[name] (setValueInInstance), so a
        // later loop variable of a name already present is stamped with the
        // FIRST entry's typespec: an enclosing declared variable of that name
        // (emplaced on entry of its block or subroutine), else the first
        // for-init variable of that name in evaluation order.  Pairs
        // tools/probe/r11u729repro/CLAUSES: a second loop variable named as
        // the first takes the first's int_typespec, named otherwise its own;
        // an enclosing local of the same name gives its own typespec.  Only a
        // run's evaluated constants are stamped (a function called in an
        // always_comb keeps its own, as before).
        std::map<std::string, const UHDM::typespec*> forInitFirst729;
        static const bool forInitOn729 = lawOn(729, "R11U729_FORINITFIRST_OFF");
        auto forInitDecl729 = [](const UHDM::assignment* as) -> const UHDM::variables* {
            auto* l = as->Lhs();
            auto* p = as->VpiParent();
            if (!l || !p || p->UhdmType() != UHDM::uhdmfor_stmt)
                return nullptr;
            if (l->UhdmType() == UHDM::uhdmref_obj || l->UhdmType() == UHDM::uhdmref_var)
                return nullptr;
            auto* v = dynamic_cast<const UHDM::variables*>(l);
            if (!v || !v->Typespec())
                return nullptr;
            auto* fs = (const UHDM::for_stmt*)p;
            bool init = fs->VpiForInitStmt() == as;
            if (!init && fs->VpiForInitStmts())
                for (auto* st : *fs->VpiForInitStmts())
                    if (st == as)
                        init = true;
            return init ? v : nullptr;
        };
        w.on = [&](const UHDM::any* o) {
            clone521.clear();
            if (!inside(o))
                return;
            const UHDM::typespec* forInitTs729 = nullptr;
            if (forInitOn729 && o->UhdmType() == UHDM::uhdmassignment)
                if (auto* fv = forInitDecl729((const UHDM::assignment*)o)) {
                    const std::string nm(fv->VpiName());
                    if (auto* enc = byName(o, nm))
                        forInitTs729 = enc;
                    else
                        forInitTs729 =
                            forInitFirst729.emplace(nm, tsOfVar(fv)).first->second;
                    lawTrace(729, "§ forInitStampFirstOfName729",
                             std::string(tf->VpiFullName()) + " " + nm + " " +
                                 std::to_string(o->VpiLineNo()) + " first " +
                                 std::to_string(forInitTs729 ? forInitTs729->VpiLineNo() : 0));
                }
            if (o->UhdmType() == UHDM::uhdmassignment) {
                auto* as = (const UHDM::assignment*)o;
                auto* r = as->Rhs();
                if (!r || r->UhdmType() != UHDM::uhdmconstant)
                    return;
                auto it = keys.find(keyOf(r));
                if (it == keys.end())
                    return;
                if (incl497 && !tfd.empty()) {
                    auto& ds = keyDefs[it->first];
                    if (!ds.empty() && !ds.count(tfd) && !ds.count("") && !importsRun521(it->first, ds))
                        return;
                    if (cloneOnly521 && (ds.empty() || ds.count(tfd) || !importsRun521(it->first, ds)))
                        return;
                    if (!ds.empty() && !ds.count(tfd) && !ds.count(""))
                        clone521 = std::string(tf->VpiFullName());
                }
                const UHDM::any* l = as->Lhs();
                const UHDM::typespec* ts = nullptr;
                const UHDM::any* act = nullptr;
                if (l && l->UhdmType() == UHDM::uhdmref_obj)
                    act = ((const UHDM::ref_obj*)l)->Actual_group();
                else if (l && l->UhdmType() == UHDM::uhdmref_var)
                    act = ((const UHDM::ref_var*)l)->Actual_group();
                if (l && (l->UhdmType() == UHDM::uhdmref_obj ||
                          l->UhdmType() == UHDM::uhdmref_var)) {
                    // local_vars is keyed by NAME: the declared variable's
                    // typespec, found through the binding or, failing it, the
                    // enclosing scopes' declarations (the for-init `i = 0`
                    // Lhs is a ref_var)
                    //
                    // § evalFuncRetNameTs519 (r11u519, R11U519_RETNAMETS_OFF)
                    // — `f = <literal>` inside f stores under the function's
                    // NAME, whose local_vars entry is the function's RETURN
                    // typespec (ExprEval.cpp evalFunc: `vars.emplace(name,
                    // funcReturnTypespec)` read from func->Return(), :8538-8550;
                    // setValueInInstance's stamp :7882-7895).  The Lhs ref_obj's
                    // binding is the separate return logic_var Surelog mints
                    // for the reference, whose typespec is another object (its
                    // range's ref_obj carries a full name, the Return's does
                    // not): uhdm2rtlil function_loop, func_forloop_onehot,
                    // many_functions, grid tools/probe/r11u519repro/cases/FN.
                    // A block or subroutine variable of that name wins, as
                    // its emplace comes first (byName).
                    if (l->VpiName() == tf->VpiName() && tf->Return() &&
                        lawOn(519, "R11U519_RETNAMETS_OFF") && !byName(as, l->VpiName()))
                        ts = tsOfVar(tf->Return());
                    if (!ts)
                        ts = tsOfVar(act);
                    if (!ts)
                        ts = byName(as, l->VpiName());
                    if (!ts && l->UhdmType() == UHDM::uhdmref_var)
                        ts = tsOfVar(l);
                    if (!ts && l->VpiName() == tf->VpiName())
                        ts = tsOfVar(tf->Return());
                }
                // § evalFuncVarSelLhs521 — a var_select Lhs: local_vars[name],
                // the whole local's declared type
                else if (l && l->UhdmType() == UHDM::uhdmvar_select &&
                         lawOn(521, "R11U521_VARSELLHS_OFF"))
                    ts = byName(as, l->VpiName());
                else if (forInitTs729)
                    ts = forInitTs729;  // § forInitStampFirstOfName729
                else
                    ts = tsOfVar(l);
                const UHDM::ref_typespec* had691 =
                    ((const UHDM::constant*)r)->Typespec();
                put(const_cast<UHDM::any*>(r), ts);
                // § evalStampFollowsLocalTs691 (r11u691,
                // R11U691_STAMPFOLLOW_OFF) — the stamp is local_vars[name],
                // the typespec the evaluated variable carries when the
                // database is written.  A local of a package typedef in a
                // package function is re-typed after this replay ran (its
                // reference moves from the package's `pk::w_t` to the
                // listing's own copy `w_t` whose Typedef_alias is
                // `pk::w_t`), and the stamp kept the object it read here.
                // Recorded now, re-pointed at the variable's final typespec
                // when that is the copy of what was stamped
                // (stampFollow691, called from uhdm_main.cpp).  Golden pair
                // tests/probe/r11u691repro/LS/l01_pkg_fn (golden `w_t` with
                // alias `pk::w_t`) against l02_pkg_fn_logic_local (a local
                // written `logic [31:0]`: no alias, the stamp is the
                // local's own typespec on the base); Surelog FuncStruct.
                if (!had691 && act && any_cast<const UHDM::variables*>(act))
                    if (auto* rt691 = ((const UHDM::constant*)r)->Typespec())
                        stampFollowRec691().emplace_back(
                            const_cast<UHDM::ref_typespec*>(rt691),
                            (const UHDM::variables*)act);
            }
            else {
                auto* rs = (const UHDM::return_stmt*)o;
                // § ternArmEncKeeps533 (r11u533, R11U533_TERNARMENC_OFF) —
                // the arm a run returned through a ternary is the stored
                // literal (Emu497::assign stamps it): its constant is an
                // operand of the return's vpiConditionOp, not the condition
                // itself (golden r11u533 TE te01 te02).
                std::vector<const UHDM::any*> cands533;
                if (const UHDM::any* r0 = rs->VpiCondition()) {
                    static const bool tern533 = lawOn(533, "R11U533_TERNARMENC_OFF");
                    if (r0->UhdmType() == UHDM::uhdmconstant)
                        cands533.push_back(r0);
                    else if (tern533 && r0->UhdmType() == UHDM::uhdmoperation &&
                             ((const UHDM::operation*)r0)->VpiOpType() == vpiConditionOp &&
                             ((const UHDM::operation*)r0)->Operands() &&
                             ((const UHDM::operation*)r0)->Operands()->size() == 3)
                        for (size_t i533 = 1; i533 < 3; i533++) {
                            auto* a533 = (*((const UHDM::operation*)r0)->Operands())[i533];
                            if (a533 && a533->UhdmType() == UHDM::uhdmconstant)
                                cands533.push_back(a533);
                        }
                }
                for (const UHDM::any* r : cands533) [&] {
                auto it = keys.find(keyOf(r));
                if (it == keys.end() || !it->second.first)
                    return;
                if (incl497 && !tfd.empty()) {
                    auto& ds = keyDefs[it->first];
                    if (!ds.empty() && !ds.count(tfd) && !ds.count("") && !importsRun521(it->first, ds))
                        return;
                    if (cloneOnly521 && (ds.empty() || ds.count(tfd) || !importsRun521(it->first, ds)))
                        return;
                    if (!ds.empty() && !ds.count(tfd) && !ds.count(""))
                        clone521 = std::string(tf->VpiFullName());
                }
                // § evalFuncRetFillReached516 — the run reached this return:
                // the parked literal takes § retUnbasedSizing's fill.
                {
                    auto& df516 = retFillDefer516();
                    auto dit = df516.find((UHDM::constant*)r);
                    if (dit != df516.end()) {
                        auto* c516 = (UHDM::constant*)r;
                        c516->VpiDecompile(dit->second);
                        c516->VpiSize((int)dit->second.size());
                        c516->VpiValue("BIN:" + dit->second);
                        c516->VpiConstType(vpiBinaryConst);
                        lawTrace(516, "§ evalFuncRetFillReached516",
                                 std::string(c516->VpiFile()) + ":" +
                                     std::to_string(c516->VpiLineNo()));
                        df516.erase(dit);
                    }
                }
                // § evalFuncNestedRetTs519 (r11u519, R11U519_NESTRETTS_OFF)
                // — the literal is the CALLEE's: `return g();` folded by
                // reduceExpr keeps the constant g's run stored under g's
                // name (evalStmt's return arm, ExprEval.cpp:8263-8275, then
                // setValueInInstance :7882-7895 with local_vars[g] = g's
                // return typespec), so it carries g's return type, not the
                // caller's (uhdm2rtlil ReturnFunctionCall; grid
                // tools/probe/r11u519repro/cases/R).  The stamp's owner is
                // the subroutine whose return variable stored it; its listing
                // is a sibling of tf's.
                const UHDM::typespec* rts = tsOfVar(tf->Return());
                if (const slang::ast::Symbol* who = it->second.second;
                    who && lawOn(519, "R11U519_NESTRETTS_OFF")) {
                    const slang::ast::Symbol* os = nullptr;
                    if (auto* sc = who->getParentScope();
                        sc && sc->asSymbol().kind == SymbolKind::Subroutine)
                        os = &sc->asSymbol();
                    const UHDM::VectorOftask_func* sib = nullptr;
                    if (os && os->name != tf->VpiName() && tf->VpiParent()) {
                        auto* par = tf->VpiParent();
                        if (auto* in = any_cast<const UHDM::instance*>(par))
                            sib = in->Task_funcs();
                        else if (par->UhdmType() == UHDM::uhdmgen_scope)
                            sib = ((const UHDM::gen_scope*)par)->Task_funcs();
                        else if (par->UhdmType() == UHDM::uhdmdesign)
                            sib = ((const UHDM::design*)par)->Task_funcs();
                    }
                    if (sib)
                        for (auto* t2 : *sib)
                            if (t2->VpiName() == os->name && t2->Return()) {
                                if (auto* t2ts = tsOfVar(t2->Return())) {
                                    rts = t2ts;
                                    lawTrace(519, "§ evalFuncNestedRetTs519",
                                             std::string(r->VpiFile()) + ":" +
                                                 std::to_string(r->VpiLineNo()));
                                }
                                break;
                            }
                }
                put(const_cast<UHDM::any*>((const UHDM::any*)r), rts);
                }();
            }
        };
        // § evalFuncPatElemTs537 — the stamped pattern operand where it stands
        std::function<void(const UHDM::any*, const UHDM::any*)> one537;
        if (!keys537.empty())
            w.any = [&](const UHDM::any* o0) {
                // a pattern's operands can be unparented: reached through the
                // operation that lists them
                if (o0->UhdmType() == UHDM::uhdmoperation) {
                    if (auto* ops = ((const UHDM::operation*)o0)->Operands())
                        for (auto* op : *ops)
                            if (op && op->VpiParent() != o0)
                                one537(op, o0);
                    return;
                }
                one537(o0, o0);
            };
        one537 = [&](const UHDM::any* o, const UHDM::any* from) {
                if (o->UhdmType() != UHDM::uhdmconstant || ((const UHDM::constant*)o)->Typespec())
                    return;
                auto k = keyOf(o);
                if (!keys537.count(k))
                    return;
                auto it = keys.find(k);
                if (it == keys.end() || !it->second.second)
                    return;
                const UHDM::typespec* ts = it->second.first
                                               ? (sub537(it->second.second) == tf->VpiName()
                                                      ? tsOfVar(tf->Return())
                                                      : nullptr)
                                               : byName(from, it->second.second->name);
                if (!ts)
                    return;
                put(const_cast<UHDM::any*>(o), ts);
                lawTrace(537, "§ evalFuncPatElemTs537", "body " + std::string(tf->VpiName()));
            };
        w.listenAny(tf);
        w.any = nullptr;
        clone521.clear();
    };
    auto listTfs = [&](UHDM::VectorOftask_func* v) {
        if (v)
            for (auto* tf : *v)
                stampTf(tf);
    };
    if (auto* v = d->AllModules())
        for (auto* m : *v)
            listTfs(m->Task_funcs());
    if (auto* v = d->AllInterfaces())
        for (auto* m : *v)
            listTfs(m->Task_funcs());
    if (auto* v = d->AllPrograms())
        for (auto* m : *v)
            listTfs(m->Task_funcs());
    if (auto* v = d->TopPackages())
        for (auto* p : *v)
            listTfs(p->Task_funcs());
    // verifier fix R11V521_IMPCLONE_OFF: the definition-view listing of a
    // package that wildcard-imports another holds the clone too, and golden
    // stamps it there as well (k09 k10; the imported package's own
    // definition-view listing stays bare)
    if (lawFixOn(521, "R11V521_IMPCLONE_OFF") && incl497)
        if (auto* v = d->AllPackages()) {
            cloneOnly521 = true;
            for (auto* p : *v) {
                std::string pn(!p->VpiDefName().empty() ? p->VpiDefName() : p->VpiName());
                if (pn.rfind("work@", 0) == 0)
                    pn.erase(0, 5);
                if (wildImports521.count(pn))
                    listTfs(p->Task_funcs());
            }
            cloneOnly521 = false;
        }
    // the compilation unit's own subroutines (golden v11u425 VQ/vq32, r11u224
    // SP/sp23)
    listTfs(d->Task_funcs());
    // § evalFuncPatElemTs537 — a pattern ACTUAL of a module's continuous
    // assignment: the definition listing's func_call argument (golden D d02
    // d11; uhdm2rtlil PatternAsFunctionArgument), typed by the callee's
    // return typespec or the local that stored it
    if (!keys537.empty() && d->AllModules()) {
        struct C537 final : public UHDM::UhdmListener {
            std::function<void(const UHDM::constant*)> on;
            void enterConstant(const UHDM::constant* const o) override { on(o); }
        };
        for (auto* m : *d->AllModules()) {
            if (!m->Cont_assigns() || !m->Task_funcs())
                continue;
            C537 l;
            l.on = [&](const UHDM::constant* c) {
                if (c->Typespec())
                    return;
                auto k = keyOf(c);
                if (!keys537.count(k))
                    return;
                auto it = keys.find(k);
                if (it == keys.end() || !it->second.second || !it->second.first)
                    return;
                for (auto* tf : *m->Task_funcs())
                    if (tf->VpiName() == sub537(it->second.second)) {
                        if (auto* ts = tsOfVar(tf->Return())) {
                            put(const_cast<UHDM::constant*>(c), ts);
                            lawTrace(537, "§ evalFuncPatElemTs537", "actual " + std::string(tf->VpiName()));
                        }
                        break;
                    }
            };
            for (auto* ca : *m->Cont_assigns())
                l.listenAny(ca);
        }
    }
    // the elaborated tree: every instance and generate scope, its own
    // subroutine listing and its continuous assignments
    std::vector<std::pair<UHDM::cont_assign*, const UHDM::any*>> elabCas;
    std::vector<std::pair<UHDM::param_assign*, const UHDM::any*>> elabPas515;
    std::function<void(const UHDM::any*)> walk = [&](const UHDM::any* o) {
        if (!o)
            return;
        UHDM::VectorOfmodule_inst* mods = nullptr;
        UHDM::VectorOfinterface_inst* ifs = nullptr;
        UHDM::VectorOfgen_scope_array* gas = nullptr;
        UHDM::VectorOfcont_assign* cs = nullptr;
        if (o->UhdmType() == UHDM::uhdmmodule_inst) {
            auto* m = (const UHDM::module_inst*)o;
            listTfs(m->Task_funcs());
            mods = m->Modules();
            ifs = m->Interfaces();
            gas = m->Gen_scope_arrays();
            cs = m->Cont_assigns();
        }
        else if (o->UhdmType() == UHDM::uhdminterface_inst) {
            auto* m = (const UHDM::interface_inst*)o;
            listTfs(m->Task_funcs());
            ifs = m->Interfaces();
            gas = m->Gen_scope_arrays();
            cs = m->Cont_assigns();
        }
        else if (o->UhdmType() == UHDM::uhdmgen_scope) {
            auto* g = (const UHDM::gen_scope*)o;
            listTfs(g->Task_funcs());
            mods = g->Modules();
            ifs = g->Interfaces();
            gas = g->Gen_scope_arrays();
            cs = g->Cont_assigns();
        }
        if (cs)
            for (auto* ca : *cs)
                elabCas.emplace_back(ca, o);
        if ((law515 && !folds515.empty()) || !foldsT519.empty() || !binPa575.empty()) {
            UHDM::VectorOfparam_assign* pv = nullptr;
            if (o->UhdmType() == UHDM::uhdmmodule_inst ||
                o->UhdmType() == UHDM::uhdminterface_inst)
                pv = ((const UHDM::instance*)o)->Param_assigns();
            else if (o->UhdmType() == UHDM::uhdmgen_scope)
                pv = ((const UHDM::gen_scope*)o)->Param_assigns();
            if (pv)
                for (auto* pa : *pv)
                    elabPas515.emplace_back(pa, o);
        }
        if (mods)
            for (auto* c : *mods)
                walk(c);
        if (ifs)
            for (auto* c : *ifs)
                walk(c);
        if (gas)
            for (auto* ga : *gas)
                if (auto* gv = ga->Gen_scopes())
                    for (auto* g : *gv)
                        walk(g);
    };
    if (auto* v = d->TopModules())
        for (auto* m : *v)
            walk(m);
    // § evalFuncFoldRetTs497 (r11u497) — THE FOLDED CALL CARRIES THE TYPE OF
    // THE VARIABLE ITS VALUE WAS STORED UNDER.  `evalFunc` hands back the
    // constant stored as the function's value (ExprEval.cpp:8608-8650), which
    // is the very object the run stored: a literal stamped by the local it was
    // first assigned to, a local's stored constant handed on by a read, a
    // freshly reduced constant stamped by the variable it was stored under
    // (the function name for `return <expr>`).  The elaborated continuous
    // assignment keeps a clone of it, its ref_typespec named after the
    // instance and pointing at a CLONE of that declared typespec (golden
    // a02, a07, b06, b10, b15, c02, c04, c09, c10, c11, c12, c18: the clone
    // sits in the weakly-referenced tail, parented at the ref_typespec).  A
    // fold the replay did not reach, or whose Rhs we keep as a call,
    // abstains.  R11U497_FOLDRETTS_OFF.
    int nf497 = 0;
    if ((!folds.empty() && fold497) || (!folds515.empty() && law515) || !foldsT519.empty() ||
        !binPa575.empty()) {
        auto tfOf = [&](const SubroutineSymbol& sub) -> const UHDM::task_func* {
            uint32_t l = 0, c = 0;
            locLineCol(sub.location, l, c);
            std::string f = fullFilePath(sub.location);
            // § ptrMapIdOrder608 (v11u608): the first task_func of the subroutine's name, file and line span wins; creation order, not address (LawState.h byId608).
            for (auto* e608 : byId608(done, [](const auto& e) { return e; }, "R11U608_PTRMAPORDER_OFF")) {
                auto* tf = *e608;
                if (tf->VpiName() == sub.name && tf->VpiFile() == f &&
                    tf->VpiLineNo() <= l && l <= tf->VpiEndLineNo())
                    return tf;
            }
            return nullptr;
        };
        auto ownerTs = [&](const slang::ast::Symbol& who) -> const UHDM::typespec* {
            const SubroutineSymbol* os = nullptr;
            for (auto* sc = who.getParentScope(); sc; sc = sc->asSymbol().getParentScope())
                if (sc->asSymbol().kind == SymbolKind::Subroutine) {
                    os = &sc->asSymbol().as<SubroutineSymbol>();
                    break;
                }
            if (!os)
                return nullptr;
            auto* tf = tfOf(*os);
            if (!tf)
                return nullptr;
            if (&who == (const slang::ast::Symbol*)os->returnValVar)
                return tsOfVar(tf->Return());
            uint32_t l = 0, c = 0;
            locLineCol(who.location, l, c);
            const UHDM::typespec* hit = nullptr;
            W v;
            v.root = tf;
            v.any = [&](const UHDM::any* o) {
                if (hit || o->VpiName() != who.name || o->VpiLineNo() != l ||
                    o->VpiColumnNo() != c)
                    return;
                if (o->UhdmType() == UHDM::uhdmio_decl ||
                    any_cast<const UHDM::variables*>(o))
                    hit = tsOfVar(o);
            };
            v.listenAny(tf);
            return hit;
        };
        // § foldBindsLocalTdClone718: the subroutine LOCAL a fold was stored
        // under (not the function's own value: golden G g04 writes another
        // form there), as ownerTs finds it
        auto ownerVar718 = [&](const slang::ast::Symbol& who) -> const UHDM::variables* {
            const SubroutineSymbol* os = nullptr;
            for (auto* sc = who.getParentScope(); sc; sc = sc->asSymbol().getParentScope())
                if (sc->asSymbol().kind == SymbolKind::Subroutine) {
                    os = &sc->asSymbol().as<SubroutineSymbol>();
                    break;
                }
            if (!os || &who == (const slang::ast::Symbol*)os->returnValVar)
                return nullptr;
            auto* tf = tfOf(*os);
            if (!tf)
                return nullptr;
            uint32_t l = 0, c = 0;
            locLineCol(who.location, l, c);
            const UHDM::variables* hit = nullptr;
            W v;
            v.root = tf;
            v.any = [&](const UHDM::any* o) {
                if (hit || o->VpiName() != who.name || o->VpiLineNo() != l ||
                    o->VpiColumnNo() != c)
                    return;
                hit = any_cast<const UHDM::variables*>(o);
            };
            v.listenAny(tf);
            return hit;
        };
        for (auto& [ca, sc] : elabCas) {
            if (!fold497)
                break;
            auto it = folds.find(keyOf(ca));
            if (it == folds.end())
                continue;
            auto* r = ca->Rhs();
            if (!r || r->UhdmType() != UHDM::uhdmconstant ||
                ((const UHDM::constant*)r)->Typespec())
                continue;
            auto* ts = ownerTs(*it->second.second);
            if (!ts)
                continue;
            // § intFoldSharesRetTs660 (r11u660, R11U660_INTFOLDTS_OFF; grid
            // tools/probe/r11u660repro/cases/H, G, F) — AN INT FOLD BINDS THE
            // DECLARED TYPESPEC ITSELF; ONLY A UINT FOLD CARRIES A CLONE.
            // Golden: every fold whose constant is INT (`-`, `*`, unary `-`,
            // a sized decimal operand: H h09 `return a - b;`, h01 a local,
            // h03 the assignment form, h05 a typedef return, h07 a module
            // instantiated twice, h11 a generate-if, h12 a package function,
            // h14 a module in a generate block; G g02, g03, g47; F f03) has
            // no typespec parented at the fold's ref_typespec, while its UINT
            // twin (h10, h02, h04, h06; G g01) has the clone in the weakly
            // referenced tail; the base cloned for both (an unreachable
            // surplus no verdict shows: H h09 STRICT_EQUAL on the base with
            // one object more than golden).  UHDM's INT reduce arms return a
            // constant whose ref_typespec writeCont_assign's adjustSize keeps
            // pointing at the evaluator's typespec (no copy is made).  The
            // reference keeps the base's name; no object is cloned.  Only
            // where § callFoldFlowKind660 ANSWERED INT (LawState.h
            // intFoldKnown660): an INT the base wrote by its own rule may be
            // golden's UINT (a parameter or enum actual, G g42, g43), whose
            // clone golden has; there the base's clone stays (abstention: G
            // g07 `f(P, 3)` INT in golden keeps the base's surplus clone).
            auto* c = (UHDM::constant*)r;
            if (c->VpiConstType() == vpiIntConst && intFoldKnown660().count(c) &&
                lawOn(660, "R11U660_INTFOLDTS_OFF")) {
                auto* rt = s.MakeRef_typespec();
                rt->VpiParent(c);
                rt->VpiFullName(((const UHDM::scope*)sc)->VpiFullName());
                rt->Actual_typespec(const_cast<UHDM::typespec*>(ts));
                c->Typespec(rt);
                ++nf497;
                lawTrace(660, "§ intFoldSharesRetTs660",
                         std::string(ca->VpiFile()) + ":" + std::to_string(ca->VpiLineNo()));
                continue;
            }
            UHDM::ElaboratorContext ctx497(&s, false, /*muteErrors=*/true);
            auto* cl = (UHDM::typespec*)UHDM::clone_tree(ts, &ctx497);
            if (!cl)
                continue;
            auto* rt = s.MakeRef_typespec();
            rt->VpiParent(c);
            rt->VpiFullName(((const UHDM::scope*)sc)->VpiFullName());
            cl->VpiParent(rt);
            rt->Actual_typespec(cl);
            c->Typespec(rt);
            ++nf497;
            lawTrace(497, "§ evalFuncFoldRetTs497",
                     std::string(ca->VpiFile()) + ":" + std::to_string(ca->VpiLineNo()));
        }
        // § evalFuncSelBinForm553 — the folded Rhs is the BIN constant the
        // select stored: `BIN:<bits>` at its own width, decompiled as the
        // bare bits (ExprEval.cpp:7600-7606, 6941-6946)
        for (auto& [ca, sc] : elabCas) {
            (void)sc;
            if (binFolds553.empty() || !Emu497::selBinOn553())
                break;
            auto bf = binFolds553.find(keyOf(ca));
            if (bf == binFolds553.end())
                continue;
            auto* r = ca->Rhs();
            if (!r || r->UhdmType() != UHDM::uhdmconstant)
                continue;
            auto* c = (UHDM::constant*)r;
            if (c->VpiConstType() != vpiUIntConst && c->VpiConstType() != vpiIntConst)
                continue;
            // a wider left side keeps the stored width (golden F f07), a
            // narrower one truncates it to its own (f16, adjustSize)
            int w = std::min(bf->second, c->VpiSize());
            if (w <= 0 || w > 64)
                continue;
            std::string_view v = c->VpiValue();
            uint64_t u = 0;
            if (v.rfind("UINT:", 0) == 0)
                u = std::strtoull(std::string(v.substr(5)).c_str(), nullptr, 10);
            else if (v.rfind("INT:", 0) == 0)
                u = (uint64_t)std::strtoll(std::string(v.substr(4)).c_str(), nullptr, 10);
            else
                continue;
            std::string bits((size_t)w, '0');
            for (int i = 0; i < w; i++)
                if ((u >> i) & 1)
                    bits[(size_t)(w - 1 - i)] = '1';
            c->VpiValue("BIN:" + bits);
            c->VpiDecompile(bits);
            c->VpiConstType(vpiBinaryConst);
            c->VpiSize(w);
            lawTrace(553, "§ evalFuncSelBinForm553",
                     std::string(ca->VpiFile()) + ":" + std::to_string(ca->VpiLineNo()));
        }
        // § paramFoldRetTs515 (r11u515) — AN UNTYPED PARAMETER WHOSE VALUE IS
        // ONE CALL CARRIES THE TYPE ITS FOLDED VALUE WAS STORED UNDER.  The
        // instance's parameter is reduced by CompileHelper::EvalFunc
        // (src/DesignCompile/EvalFunc.cpp:48-85, reached from reduceExpr's
        // func_call arm, CompileExpression.cpp:4125), whose ExprEval::evalFunc
        // hands back the constant the run stored as the function's value
        // (third_party/UHDM/templates/ExprEval.cpp:8615-8703): stamped by
        // setValueInInstance with the typespec of the variable it was stored
        // under (ExprEval.cpp:7876-7896: the function name for `f = ..` and
        // `return ..`, a local for `return t`), cloned on a logic return.
        // With no declared type the parameter keeps that object as its
        // elaborated value: golden P p01 p02 p07 p09 p13 p15 (RepeatStmt,
        // Func128Bits, func_tern_hint) list a ref_typespec named after the
        // instance or scope, pointing at a clone of the declared typespec, and
        // the value is as wide as that type (p03 `int` 32, p06 `logic [3:0]`
        // local 4, where ours wrote 64 and 8).  A typed parameter (p04, p05),
        // a call under an operator (p10), a fold our emission does not make,
        // or a value the replay did not reach abstains.
        // R11U515_PARAMFOLDTS_OFF.
        static const bool pf516 = lawOn(516, "R11U516_PARAMFOLD_OFF");
        for (auto& [pa, sc] : elabPas515) {
            if (!law515)
                break;
            auto* lhs = pa->Lhs();
            auto* r = pa->Rhs();
            // verifier fix R11V516_FOLD514_OFF (v11u516) — ONE RULE, THREE
            // SITES.  § constFuncFoldReturnTs514 (ParamEmit.cpp, at
            // emission) types an untyped call-valued parameter with the
            // function's RETURN typespec and width; this law, run after the
            // 497 replay, knows the variable the value was really stored
            // under (a local for `return t`, golden r11u515 P p06), clones
            // its typespec and types the `assign y = P;` copy.  Where the
            // replay folded the call, this law's typing replaces 514's (the
            // 514 typing alone left r11u515 CA p01-p15 and v11u515 A/C
            // NOT_EQUAL at 0543368e9); where it did not, 514's stays.
            static const bool fold514v = lawFixOn(516, "R11V516_FOLD514_OFF");
            const UHDM::typespec* ts514 = nullptr;
            if (r && r->UhdmType() == UHDM::uhdmconstant &&
                ((const UHDM::constant*)r)->Typespec() && fold514v) {
                auto f5 = funcFold514().find((UHDM::constant*)r);
                if (f5 != funcFold514().end() &&
                    ((const UHDM::constant*)r)->Typespec()->Actual_typespec() == f5->second)
                    ts514 = f5->second;
            }
            if (!lhs || !r || r->UhdmType() != UHDM::uhdmconstant ||
                (((const UHDM::constant*)r)->Typespec() && !ts514))
                continue;
            auto it = folds515.find(
                Key{std::string(lhs->VpiFile()), lhs->VpiLineNo(), lhs->VpiColumnNo(), 0, 0});
            if (it == folds515.end())
                continue;
            auto fw = it->second;
            if (path515v) {
                auto at = foldsAt515.find(std::make_pair(
                    it->first, std::string(((const UHDM::scope*)sc)->VpiFullName())));
                if (at == foldsAt515.end())
                    continue;
                fw = at->second;
            }
            auto* ts = ownerTs(*fw.second);
            if (!ts)
                continue;
            // verifier fix R11V516_NOCLONE_OFF (v11u516) — evalFunc clones
            // the returned constant only for a LOGIC return type
            // (ExprEval.cpp:8649-8684: `tps->UhdmType() ==
            // uhdmlogic_typespec` -> clone_tree(c)); any other return type
            // hands back the stored object itself, whose reference points at
            // the declared typespec, no clone in the tail (golden r11u514 CF
            // f01 f02 f04 f06 f09, v11u515 A a08 a19 a38 a41 a45 a46, C c08
            // c38: the bytes § constFuncFoldReturnTs514 wrote).
            bool clone516 = true;
            if (lawFixOn(516, "R11V516_NOCLONE_OFF")) {
                auto* rtf = tfOf(*fw.first);
                auto* rts516 =
                    rtf && rtf->UhdmType() == UHDM::uhdmfunction
                        ? tsOfVar(((const UHDM::function*)rtf)->Return())
                        : nullptr;
                clone516 = !rts516 || rts516->UhdmType() == UHDM::uhdmlogic_typespec;
            }
            UHDM::ElaboratorContext ctx515(&s, false, /*muteErrors=*/true);
            auto* cl = clone516 ? (UHDM::typespec*)UHDM::clone_tree(ts, &ctx515)
                                : const_cast<UHDM::typespec*>(ts);
            if (!cl)
                continue;
            auto* c = (UHDM::constant*)r;
            if (ts514) {
                // drop 514's reference (its actual is the function's own
                // return typespec): the constant reads as 515 alone wrote it
                auto* r514 = c->Typespec();
                c->Typespec(nullptr);
                s.Erase(r514);
                lawTrace(516, "§ fold514Reconciled", std::string(lhs->VpiName()));
            }
            auto* rt = s.MakeRef_typespec();
            rt->VpiParent(c);
            rt->VpiFullName(((const UHDM::scope*)sc)->VpiFullName());
            if (clone516)
                cl->VpiParent(rt);
            rt->Actual_typespec(cl);
            c->Typespec(rt);
            auto& who = *fw.second;
            // § foldBindsLocalTdClone718: the untyped parameter's fold alike
            // (golden G g05)
            if (auto* ov = ownerVar718(who))
                foldLocalTd718().push_back({c, ov, ts});
            // verifier fix R11V516_SHAREDCA_OFF (v11u516) — a constant the
            // `assign y = P;` fold shares (an INT, adjustSize'd IN PLACE to
            // the left side, § caFoldTsFollowsPa487) already has its final
            // width: golden v11u515 C c38 (size 8 under an 8-bit y)
            const bool shared516 = lawFixOn(516, "R11V516_SHAREDCA_OFF") && c->VpiParent() &&
                                   c->VpiParent()->UhdmType() == UHDM::uhdmcont_assign;
            if (shared516)
                ;
            else if (who.isValue() && (c->VpiConstType() == vpiUIntConst ||
                                  c->VpiConstType() == vpiIntConst)) {
                auto w = who.as<slang::ast::ValueSymbol>().getType().getBitstreamWidth();
                if (w > 0 && w <= 64)
                    c->VpiSize((int)w);
            }
            // § evalFuncParamFoldSize516 (r11u516, R11U516_PARAMFOLD_OFF;
            // widens § paramFoldRetTs515, reconciled by v11u516) — THE WIDTH
            // FOLLOWS THE STORED VARIABLE IN EVERY VALUE FORM.  The returned
            // object is the one setValueInInstance stored (ExprEval.cpp:
            // 8608-8650, :7876-7896), and an untyped parameter has no
            // typespec of its own for adjustSize to apply
            // (DesignElaboration.cpp:2609-2622), so a value our fold writes
            // in another form (BIN, HEX, wider than 64 bits) is as wide as
            // the stored variable's integral type too (golden FuncStatic
            // `value1 = accumulate1(2)`, `static int acc`: size 32;
            // tools/probe/r11u516repro/cases/F).
            else if (pf516 && who.isValue() && c->VpiConstType() != vpiRealConst &&
                     c->VpiConstType() != vpiStringConst) {
                auto& wt516 = who.as<slang::ast::ValueSymbol>().getType();
                if (wt516.isIntegral() && wt516.getBitWidth() > 0 &&
                    c->VpiSize() != (int)wt516.getBitWidth()) {
                    c->VpiSize((int)wt516.getBitWidth());
                    lawTrace(516, "§ evalFuncParamFoldSize516", std::string(lhs->VpiName()));
                }
            }
            lawTrace(515, "§ paramFoldRetTs515",
                     std::string(lhs->VpiFile()) + ":" + std::to_string(lhs->VpiLineNo()));
            // The same scope's continuous assignment that reads the parameter
            // (`assign y = P;`): writeCont_assign reduces the reference to
            // the parameter's value and keeps adjustSize's copy of it
            // (UhdmWriter.cpp:2251-2281), whose ref_typespec is cloned with
            // the constant and points at the same declared-type clone
            // (golden P p01 p02 p08 p15).  Ours wrote that copy untyped.
            for (auto& [ca, csc] : elabCas) {
                if (csc != sc || !ca->Rhs() || ca->Rhs()->UhdmType() != UHDM::uhdmconstant)
                    continue;
                auto* cc = (UHDM::constant*)ca->Rhs();
                // R11V516_FOLD514_OFF: with 514's typing on the parameter the
                // copy kept the fold's drained typespec (§ caFoldTsFollowsPa487
                // drops it only for an untyped Rhs): drop it, as 515 alone
                // would have read it
                if (cc != c && ts514 && cc->Typespec() && keyOf(cc) == keyOf(c)) {
                    auto* r0 = (UHDM::ref_typespec*)cc->Typespec();
                    auto* a0 = r0->Actual_typespec();
                    cc->Typespec(nullptr);
                    if (a0 && a0->VpiParent() == r0)
                        s.Erase(a0);
                    s.Erase(r0);
                }
                if (cc == c || cc->Typespec() || keyOf(cc) != keyOf(c))
                    continue;
                auto* rt2 = s.MakeRef_typespec();
                rt2->VpiParent(cc);
                rt2->VpiFullName(((const UHDM::scope*)sc)->VpiFullName());
                rt2->Actual_typespec(cl);
                cc->Typespec(rt2);
                lawTrace(515, "§ paramFoldRetTs515 ca",
                         std::string(ca->VpiFile()) + ":" + std::to_string(ca->VpiLineNo()));
            }
        }
        // § typedParamFoldTs519 (r11u519, R11U519_TYPEDPARAMTS_OFF) — A
        // TYPED PARAMETER WHOSE VALUE IS ONE CALL KEEPS THE TYPESPEC THE
        // FOLDED VALUE WAS STORED UNDER, NOT ITS OWN.  The returned constant
        // (ExprEval::evalFunc, ExprEval.cpp:8615-8703) already carries the
        // stored-under variable's typespec (setValueInInstance,
        // ExprEval.cpp:7882-7895), and the declared type only attaches a
        // typespec to an Rhs that has none (`if (rhs->Typespec() == nullptr)`,
        // src/DesignCompile/CompileHelper.cpp:4330-4335): golden grid
        // tools/probe/r11u519repro/cases/T t01 t02 t03 t05 t08 t09 t10 t11 t12
        // (`localparam int P = f(3)` -> f's `int` at 2:22; a `return t` local
        // -> t's; an overridden port read by the call, a parameter port, a
        // generate scope, a package function too); uhdm2rtlil
        // func_clog2_const_eval, Surelog ArrayExprFuncArg.  The width stays
        // the parameter's (adjustSize).  Abstains: a call under an operator
        // (t07: golden keeps the parameter's own), a logic-vector parameter
        // whose stored-under type is not a logic typespec (t04: golden an
        // unlocated logic_typespec), a value the replay did not reach.
        for (auto& [pa, sc] : elabPas515) {
            if (foldsT519.empty())
                break;
            auto* lhs = pa->Lhs();
            auto* r = pa->Rhs();
            if (!lhs || !r || r->UhdmType() != UHDM::uhdmconstant)
                continue;
            auto* c = (UHDM::constant*)r;
            auto* rt = c->Typespec();
            if (!rt || !rt->Actual_typespec())
                continue;
            auto at = foldsT519.find(std::make_pair(
                Key{std::string(lhs->VpiFile()), lhs->VpiLineNo(), lhs->VpiColumnNo(), 0, 0},
                std::string(((const UHDM::scope*)sc)->VpiFullName())));
            if (at == foldsT519.end())
                continue;
            auto* ts = ownerTs(*at->second.second);
            if (!ts)
                continue;
            // § foldBindsLocalTdClone718: a parameter declared with the very
            // typespec the local carried when the replay ran (`localparam
            // pk::v_t X = pk::f(3)`, golden G g01) is recorded too
            const bool same718 = ts == rt->Actual_typespec();
            if (same718 && !lawOn(718, "R11U718_FOLDLOCALTD_OFF"))
                continue;
            // § typedParamRetLitSize646 — the abstention is for a value the
            // call computed (r11u519 T t04: `return x + 1`); a body literal
            // handed back uncopied keeps the typespec its store stamped,
            // under a logic-vector parameter too (golden RL rl03: `int b;
            // b = 2; return b;` under `logic [7:0] P` binds b's int)
            bool lit646 = false;
            if (rt->Actual_typespec()->UhdmType() == UHDM::uhdmlogic_typespec &&
                ts->UhdmType() != UHDM::uhdmlogic_typespec) {
                if (!(litT646.count(at->first) && Emu497::retLitOn646()))
                    continue;
                lit646 = true;
            }
            // a same-scope `assign y = P;` sharing this constant: writeCont_assign
            // adjustSize's the shared object to its left side in place
            // (UhdmWriter.cpp:2251-2281), and golden keeps the parameter's own
            // typespec there (tests/probe/r11u515repro/cases/CA p05, EQUAL on
            // the base): abstain
            // (ours writes that adjustSize'd typespec unlocated, as golden's
            // is: a reference whose actual has no location is left alone)
            bool sharedCa = rt->Actual_typespec()->VpiLineNo() == 0;
            // § callRetDecLitShareTs709v (v11u709, R11V709_SHARECATS_OFF; grid
            // tools/probe/v11u709repro/cases/T, cases tests/probe/v11u709repro/
            // cases/T) — THE INT CONSTANT § callRetDecLitInt709 WRITES, READ
            // WHOLE BY `assign s = P;`, KEEPS THE FUNCTION'S RETURN TYPESPEC.
            // That INT constant is the one object the parameter and the
            // assignment share (golden, as ours since the law), and golden
            // still binds its reference to the typespec the value was stored
            // under (T t01 `int f` return 2:22; t02 a narrower left side,
            // t03 a wider one, t04 an `int unsigned` parameter, t08 `byte`,
            // t09 two assignments, t11 a top module, t13 a module function
            // alike); ours bound the parameter's own (6:22).  The shared-CA
            // abstention below stays for every other constant (r11u515 p05).
            const bool dec709v = retDecLitConst709v().count((const UHDM::any*)c) > 0;
            for (auto& [ca, csc] : elabCas)
                if (csc == sc && ca->Rhs() == (const UHDM::any*)c && !dec709v)
                    sharedCa = true;
            if (dec709v)
                lawTrace(709, "§ callRetDecLitShareTs709v", std::string(lhs->VpiName()));
            if (sharedCa)
                continue;
            // § foldReadTsAbstain718v: a parameter Surelog's setRange retypes
            const bool read718v_ = read718v.count(at->first) > 0;
            if (read718v_)
                lawTrace(718, "§ foldReadTsAbstain718v", std::string(lhs->VpiName()));
            if (same718) {
                if (!read718v_)
                    if (auto* ov = ownerVar718(*at->second.second))
                        foldLocalTd718().push_back({c, ov, ts});
                continue;
            }
            // a fresh reference: ours may share the old one with another use
            auto* rt2 = s.MakeRef_typespec();
            rt2->VpiParent(c);
            rt2->VpiFullName(rt->VpiFullName());
            rt2->VpiName(rt->VpiName());
            rt2->Actual_typespec(const_cast<UHDM::typespec*>(ts));
            c->Typespec(rt2);
            // § typedParamRetLitSize646 — the parameter's own reference the
            // constant held is the constant's alone here (its actual, the
            // declared logic typespec, stays with the parameter): it goes
            if (lit646 && rt->VpiParent() == (const UHDM::any*)c) {
                lawTrace(646, "§ typedParamRetLitSize646", "logic param ts");
                s.Erase((UHDM::ref_typespec*)rt);
            }
            lawTrace(519, "§ typedParamFoldTs519",
                     std::string(lhs->VpiFile()) + ":" + std::to_string(lhs->VpiLineNo()));
            // § foldBindsLocalTdClone718: re-bound at the end (TaskFuncEmit.cpp
            // foldLocalTdClone718) when the local is re-typed to its copy
            if (!read718v_)
                if (auto* ov = ownerVar718(*at->second.second))
                    foldLocalTd718().push_back({c, ov, ts});
        }
        // § paramFoldSelBin575 (r11u575, R11U575_PARAMBIN_OFF) — A PARAMETER
        // FOLDED FROM A CALL WHOSE LAST STORE OF THE FUNCTION'S VALUE WAS A
        // SELECT WRITE IS THE BIN-FORM CONSTANT THAT WRITE LEFT, WRITTEN
        // `<w>'b<bits>`.  The select arm of ExprEval::setValueInInstance stores
        // `BIN:<bits>` at the variable's width with the bare bits as its
        // decompile (third_party/Surelog/third_party/UHDM/templates/
        // ExprEval.cpp:7600-7606, 6941-6946; § evalFuncSelBinForm553, which
        // writes it on a folded continuous assignment), evalFunc hands that
        // object back (ExprEval.cpp:8615-8703) and the instance's parameter
        // keeps it: golden tests/probe/r11u575repro/cases/A a01 (`[2:0]`
        // parameter: `3'b001`, size 3, vpiBinaryConst), a02 and a04 (a wider
        // `[7:0]` / `int` parameter keeps the stored width 3), a03 (a narrower
        // `[1:0]` truncates: `2'b01`, size 2), a05 (untyped), a07 (a loop
        // whose condition reads parameters, § paramRootCondReads575), a08 (a
        // top module), a09 (a `return t` local); uhdm2rtlil func_upto (512
        // instances, `3'b000` .. `3'b001`).  A last whole store (a06) stays an
        // integer.  Only a non-negative integer constant our emission folded
        // is rewritten; a value wider than 64 bits abstains.
        for (auto& [pa, sc] : elabPas515) {
            if (binPa575.empty())
                break;
            auto* lhs = pa->Lhs();
            auto* r = pa->Rhs();
            if (!lhs || !r || r->UhdmType() != UHDM::uhdmconstant)
                continue;
            auto at = binPa575.find(std::make_pair(
                Key{std::string(lhs->VpiFile()), lhs->VpiLineNo(), lhs->VpiColumnNo(), 0, 0},
                std::string(((const UHDM::scope*)sc)->VpiFullName())));
            if (at == binPa575.end())
                continue;
            auto* c = (UHDM::constant*)r;
            if (c->VpiConstType() != vpiUIntConst && c->VpiConstType() != vpiIntConst)
                continue;
            int w = std::min(at->second, c->VpiSize());
            if (w <= 0 || w > 64)
                continue;
            // § binNameFollows718: a parameter narrower than the BIN
            // value it names abstains (golden H h11: `[1:0]` under a 4-bit
            // `X` writes the bare bits `11` as its decompile, a form not
            // written here)
            if (keys718.count(at->first) && c->VpiSize() < at->second) {
                lawTrace(718, "§ binNameFollows718 narrower", std::string(lhs->VpiName()));
                continue;
            }
            std::string_view v = c->VpiValue();
            uint64_t u = 0;
            if (v.rfind("UINT:", 0) == 0)
                u = std::strtoull(std::string(v.substr(5)).c_str(), nullptr, 10);
            else if (v.rfind("INT:", 0) == 0 && v.size() > 4 && v[4] != '-')
                u = std::strtoull(std::string(v.substr(4)).c_str(), nullptr, 10);
            else
                continue;
            std::string bits((size_t)w, '0');
            for (int i = 0; i < w; i++)
                if ((u >> i) & 1)
                    bits[(size_t)(w - 1 - i)] = '1';
            // § binParamContShares710: the value before the rewrite
            const std::string v710(v);
            // a generate block's parameter object carries the value too
            // (golden A a12: `parameter C` BIN:001)
            if (lhs->UhdmType() == UHDM::uhdmparameter &&
                ((const UHDM::parameter*)lhs)->VpiValue() == v)
                ((UHDM::parameter*)lhs)->VpiValue("BIN:" + bits);
            c->VpiValue("BIN:" + bits);
            c->VpiDecompile(std::to_string(w) + "'b" + bits);
            c->VpiConstType(vpiBinaryConst);
            c->VpiSize(w);
            lawTrace(575, "§ paramFoldSelBin575",
                     std::string(lhs->VpiFile()) + ":" + std::to_string(lhs->VpiLineNo()));
            // § binParamContShares710 (r11u710, R11U710_BINCASHARE_OFF) — the
            // same scope's `assign y = P;` holds THE PARAMETER'S OWN BIN
            // constant.  writeCont_assign reduces the reference to the
            // parameter's value object and hands it to adjustSize
            // (third_party/Surelog/src/DesignCompile/UhdmWriter.cpp:2276-2290),
            // which clones a UINT constant (CompileHelper.cpp:4600-4612, the
            // `uniquify` copy the base writes) but rewrites a BIN one in place
            // and returns it: the continuous assignment's Rhs is that object
            // and it is reparented there (golden tools/probe/r11u710repro/
            // cases/S s09 `X = pk::sum(64)` read by `assign o = X`, X 5 bits
            // under a 5-bit o; s04 s11; against s03 whose UINT fold keeps two
            // objects).  Abstains where the left side is narrower than the
            // BIN width (adjustSize truncates the parameter's own object) and
            // where more than one continuous assignment reads it.
            if (lawOn(710, "R11U710_BINCASHARE_OFF")) {
                UHDM::cont_assign* ca710 = nullptr;
                UHDM::constant* cc710 = nullptr;
                int n710 = 0;
                for (auto& [ca, csc] : elabCas) {
                    if (csc != sc || !ca->Rhs() || ca->Rhs()->UhdmType() != UHDM::uhdmconstant)
                        continue;
                    auto* cc = (UHDM::constant*)ca->Rhs();
                    if (cc == c || keyOf(cc) != keyOf(c))
                        continue;
                    ++n710;
                    ca710 = ca;
                    cc710 = cc;
                }
                if (n710 == 1 && cc710->VpiSize() >= w &&
                    (cc710->VpiConstType() == vpiUIntConst ||
                     cc710->VpiConstType() == vpiIntConst) &&
                    cc710->VpiValue() == v710) {
                    // (the replaced copy is left unreferenced: the writer's
                    // collection drops it; it may be shared, so it is not erased)
                    ca710->Rhs(c);
                    c->VpiParent(ca710);
                    lawTrace(710, "§ binParamContShares710",
                             std::string(lhs->VpiFile()) + ":" + std::to_string(lhs->VpiLineNo()));
                }
            }
        }
        // § foldIndexReadTsCopy729 (r11u729, R11U729_FOLDTSCOPY_OFF; rows
        // ParamUnpacked2DDefault, param_2d_unpacked_default_map) — AN
        // ELABORATED PARAMETER FOLDED FROM ONE CALL, TYPED BY A MODULE
        // TYPEDEF WRITTEN AS PACKED DIMENSIONS OVER ANOTHER TYPEDEF, AND READ
        // BY A SELECT WITH A VARIABLE INDEX (`localparam map_t T = f(); assign
        // o = T[i];`) KEEPS ITS CONSTANT UNDER A COPY OF THE TYPEDEF, not the
        // typedef itself (§ typedParamFoldTs519's binding).  Golden's
        // parameter constant binds `map_t` under a reference held by an
        // unparented constant of the same value (bare bits as its decompile,
        // the constant the call handed back), and that copy has no instance,
        // its names under the bare `map_t` (`map_t`, `map_t.ent_t`, a bound's
        // `map_t.W`), its element a copy of the element alias clone whose
        // alias binds a copy of the element typedef, neither with an
        // instance.  One per parameter and instance, not per reader (golden
        // r11u729 S: s01 one reader, s02 two readers of one parameter: one;
        // s04 two parameters: two; s06, s07, s08 one, two, three instances;
        // s09 an overridden instance: two; s10 an always_comb reader).
        // Clauses: a constant index (s03), a whole read (s05's second
        // parameter), a value that is no call (s12) and a keyword vector
        // typedef (s13) keep the base's binding; a reader inside a function
        // abstains.
        if (!foldsT519.empty() && lawOn(729, "R11U729_FOLDTSCOPY_OFF"))
            for (auto& [pa, sc] : elabPas515) {
                auto* lhs = pa->Lhs();
                auto* r = pa->Rhs();
                if (!lhs || !r || r->UhdmType() != UHDM::uhdmconstant ||
                    lhs->UhdmType() != UHDM::uhdmparameter)
                    continue;
                if (!foldsT519.count(std::make_pair(
                        Key{std::string(lhs->VpiFile()), lhs->VpiLineNo(), lhs->VpiColumnNo(), 0, 0},
                        std::string(((const UHDM::scope*)sc)->VpiFullName()))))
                    continue;
                auto* c = (UHDM::constant*)r;
                auto* rt = (UHDM::ref_typespec*)c->Typespec();
                auto* act = rt ? (const UHDM::typespec*)rt->Actual_typespec() : nullptr;
                if (!act || act->UhdmType() != UHDM::uhdmlogic_typespec || !act->Instance() ||
                    act->VpiName().empty())
                    continue;
                auto* lt = (const UHDM::logic_typespec*)act;
                auto* ler = lt->Elem_typespec();
                auto* ac = ler ? (const UHDM::typespec*)ler->Actual_typespec() : nullptr;
                if (!ac || ac->UhdmType() != UHDM::uhdmlogic_typespec || ac->VpiParent() ||
                    ac->Instance() || !((const UHDM::logic_typespec*)ac)->Typedef_alias())
                    continue;
                auto* base = (const UHDM::typespec*)((const UHDM::logic_typespec*)ac)
                                 ->Typedef_alias()
                                 ->Actual_typespec();
                if (!base || base->UhdmType() != UHDM::uhdmlogic_typespec)
                    continue;
                struct Rd729 final : public UHDM::UhdmListener {
                    const UHDM::any* scope = nullptr;
                    std::string name, full;
                    bool found = false;
                    void enterAny(const UHDM::any* const o) override {
                        if (found || o->UhdmType() != UHDM::uhdmbit_select)
                            return;
                        auto* b = (const UHDM::bit_select*)o;
                        if (b->VpiName() != name || !b->VpiIndex() ||
                            b->VpiIndex()->UhdmType() == UHDM::uhdmconstant)
                            return;
                        const UHDM::any* p = b->VpiParent();
                        for (; p; p = p->VpiParent()) {
                            auto k = p->UhdmType();
                            if (k == UHDM::uhdmmodule_inst || k == UHDM::uhdmgen_scope ||
                                k == UHDM::uhdmfunction || k == UHDM::uhdmtask ||
                                k == UHDM::uhdminterface_inst)
                                break;
                        }
                        // (the elaborated scope's continuous assignment may be
                        // the definition's own object: the walk from the scope
                        // and the full name decide, a subroutine abstains)
                        if (p && p->UhdmType() != UHDM::uhdmfunction &&
                            p->UhdmType() != UHDM::uhdmtask)
                            found = true;
                    }
                } rd;
                rd.scope = sc;
                rd.name = std::string(lhs->VpiName());
                rd.full = std::string(((const UHDM::parameter*)lhs)->VpiFullName());
                // the scope's own continuous assignments and processes (a
                // nested instance or scope is not walked)
                {
                    const UHDM::VectorOfcont_assign* cav = nullptr;
                    const UHDM::VectorOfprocess_stmt* prv = nullptr;
                    if (sc->UhdmType() == UHDM::uhdmmodule_inst) {
                        cav = ((const UHDM::module_inst*)sc)->Cont_assigns();
                        prv = ((const UHDM::module_inst*)sc)->Process();
                    }
                    else if (sc->UhdmType() == UHDM::uhdmgen_scope) {
                        cav = ((const UHDM::gen_scope*)sc)->Cont_assigns();
                        prv = ((const UHDM::gen_scope*)sc)->Process();
                    }
                    if (cav)
                        for (auto* ca : *cav)
                            rd.listenAny(ca);
                    if (prv)
                        for (auto* pr : *prv)
                            rd.listenAny(pr);
                }
                if (!rd.found)
                    continue;
                const std::string tn(act->VpiName());
                const std::string oldPfx(ler->VpiFullName());
                // the constant the call handed back
                auto* c0 = s.MakeConstant();
                c0->VpiValue(std::string(c->VpiValue()));
                c0->VpiSize(c->VpiSize());
                c0->VpiConstType(c->VpiConstType());
                std::string dec(c->VpiDecompile());
                if (auto q = dec.find("'b"); q != std::string::npos && c->VpiConstType() == vpiBinaryConst)
                    dec = dec.substr(q + 2);
                c0->VpiDecompile(dec);
                c0->VpiFile(c->VpiFile());
                c0->VpiLineNo(c->VpiLineNo());
                c0->VpiColumnNo(c->VpiColumnNo());
                c0->VpiEndLineNo(c->VpiEndLineNo());
                c0->VpiEndColumnNo(c->VpiEndColumnNo());
                auto* r0 = s.MakeRef_typespec();
                r0->VpiParent(c0);
                c0->Typespec(r0);
                auto copyTs = [&](const UHDM::typespec* from, UHDM::any* parent) {
                    auto* t = s.MakeLogic_typespec();
                    t->VpiName(std::string(from->VpiName()));
                    t->VpiFile(from->VpiFile());
                    t->VpiLineNo(from->VpiLineNo());
                    t->VpiColumnNo(from->VpiColumnNo());
                    t->VpiEndLineNo(from->VpiEndLineNo());
                    t->VpiEndColumnNo(from->VpiEndColumnNo());
                    t->VpiParent(parent);
                    if (auto* rs = ((const UHDM::logic_typespec*)from)->Ranges()) {
                        auto* rv = s.MakeRangeVec();
                        for (auto* rg : *rs) {
                            UHDM::ElaboratorContext ec(&s, false, /*muteErrors=*/true);
                            auto* rc = (UHDM::range*)UHDM::clone_tree(rg, &ec);
                            if (!rc)
                                continue;
                            rc->VpiParent(t);
                            rv->push_back(rc);
                        }
                        t->Ranges(rv);
                    }
                    return t;
                };
                auto* t0 = copyTs(act, r0);
                r0->Actual_typespec(t0);
                // the bound's references take the bare typedef name
                struct Rn729 final : public UHDM::UhdmListener {
                    std::string oldPfx, newPfx;
                    void enterAny(const UHDM::any* const o) override {
                        if (o->UhdmType() != UHDM::uhdmref_obj)
                            return;
                        auto* ro = (UHDM::ref_obj*)o;
                        std::string f(ro->VpiFullName());
                        if (!oldPfx.empty() && f.compare(0, oldPfx.size(), oldPfx) == 0)
                            ro->VpiFullName(newPfx + f.substr(oldPfx.size()));
                    }
                } rn;
                rn.oldPfx = oldPfx;
                rn.newPfx = tn;
                if (t0->Ranges())
                    for (auto* rg : *t0->Ranges())
                        rn.listenAny(rg);
                auto* er = s.MakeRef_typespec();
                er->VpiFullName(tn);
                er->VpiParent(t0);
                auto* e1 = copyTs(base, er);
                er->Actual_typespec(e1);
                t0->Elem_typespec(er);
                auto* ar = s.MakeRef_typespec();
                ar->VpiFullName(tn + "." + std::string(base->VpiName()));
                ar->VpiParent(e1);
                auto* e2 = copyTs(base, ar);
                ar->Actual_typespec(e2);
                e1->Typedef_alias(ar);
                rt->Actual_typespec(t0);
                foldTsCopy729().emplace_back(t0, sc);
                lawTrace(729, "§ foldIndexReadTsCopy729",
                         std::string(((const UHDM::parameter*)lhs)->VpiFullName()));
            }
    }
    lawTrace(497, "§ evalFuncLocalLitTs497", "keys " + std::to_string(keys.size()) +
                                                 " stamped " + std::to_string(n497) +
                                                 " folds " + std::to_string(nf497));
}

// § tfSigningUnreachedCopyRefErased664v (v11u664, R11V664_UNREACHTS_OFF) —
// under --elabuhdm the elaborator copies a subroutine's io_decls (per
// instance of a module's function in a generate-for of three, per call of a
// class task, per import of a package function), and the base already leaves
// those copies unreached; the reference § tfSigningOnlyFormalTyped664 writes
// on a formal goes with each copy, so the file held unreached references
// neither golden nor the base holds (tools/probe/v11u664repro/cases/F h25:
// unreached 138 -> 150, twelve `ref_typespec ^io_decl`; F h28 5 -> 6; the
// master's x06 34 -> 36).  Surelog saves with its garbage collection on:
// golden's file holds nothing its walk misses.  After everything, before
// the save: a ref_typespec no walk from the designs reaches, parented by an
// io_decl whose typespec it is, whose actual is a logic_typespec the law
// minted, leaves the file and the io_decl's typespec field; a minted
// logic_typespec no walk reaches, without a parent, that no surviving
// reference names leaves too.  Nothing reached is touched; the step
// abstains whole when a kept object names an erased one or a walk from the
// kept unreached objects meets one.  Default mode: the law's references are
// all reached (nothing fires).
void tfSigningLeftoverSweep664v(UHDM::Serializer& s, UHDM::design* d) {
    auto& minted = tfSigningTs664();
    if (!d || minted.empty() || !lawOn(664, "R11U664_TFSIGNING_OFF") ||
        !fixOn(664, "R11V664_UNREACHTS_OFF")) {
        minted.clear();
        return;
    }
    std::unordered_set<const UHDM::any*> lts;
    for (auto& kv : minted)
        if (kv.second)
            lts.insert(kv.second);
    minted.clear();
    UHDM::UhdmListener l;
    l.listenDesign(d);
    const auto& vis = l.getVisited();
    std::unordered_set<const UHDM::any*> live;
    for (auto& kv : s.AllObjects())
        if (kv.first)
            live.insert((const UHDM::any*)kv.first);
    auto un = [&](const UHDM::any* o) { return o && live.count(o) && !vis.count(o); };
    std::vector<std::pair<UHDM::io_decl*, UHDM::ref_typespec*>> refs;
    for (auto* o : live) {
        if (!un(o) || o->UhdmType() != UHDM::uhdmref_typespec)
            continue;
        auto* rt = (UHDM::ref_typespec*)o;
        if (!rt->Actual_typespec() || !lts.count(rt->Actual_typespec()))
            continue;
        auto* par = (UHDM::any*)rt->VpiParent();
        if (!par || par->UhdmType() != UHDM::uhdmio_decl ||
            ((UHDM::io_decl*)par)->Typespec() != rt)
            continue;
        refs.push_back({(UHDM::io_decl*)par, rt});
    }
    if (refs.empty())
        return;
    std::unordered_set<const UHDM::any*> drop;
    for (auto& pr : refs)
        drop.insert(pr.second);
    // the minted typespecs no walk reaches and no kept reference names
    std::unordered_set<const UHDM::any*> named;
    for (auto* o : live)
        if (o->UhdmType() == UHDM::uhdmref_typespec && !drop.count(o))
            if (auto* t = ((const UHDM::ref_typespec*)o)->Actual_typespec())
                named.insert(t);
    for (auto* t : lts)
        if (un(t) && !named.count(t) && !t->VpiParent())
            drop.insert(t);
    // a kept object that names an erased one (parent, actual) keeps all
    for (auto* o : live) {
        if (drop.count(o))
            continue;
        bool bad = o->VpiParent() && drop.count(o->VpiParent());
        if (o->UhdmType() == UHDM::uhdmref_typespec)
            bad = bad || drop.count(((const UHDM::ref_typespec*)o)->Actual_typespec());
        if (bad) {
            lawTrace(664, "§ tfSigningUnreachedCopyRefErased664v",
                     "abstain: a kept object names an erased one");
            return;
        }
    }
    for (auto& pr : refs)
        pr.first->Typespec(nullptr);
    UHDM::UhdmListener l2;
    for (auto* o : live)
        if (un(o) && !drop.count(o) && !l2.getVisited().count(o))
            l2.listenAny(o);
    for (auto* x : drop)
        if (l2.getVisited().count(x)) {
            for (auto& pr : refs)
                pr.first->Typespec(pr.second);
            lawTrace(664, "§ tfSigningUnreachedCopyRefErased664v",
                     "abstain: a kept unreached object reaches an erased one");
            return;
        }
    for (auto* o : drop) {
        lawTrace(664, "§ tfSigningUnreachedCopyRefErased664v",
                 std::string(UHDM::UhdmName(o->UhdmType())) + " " +
                     std::string(o->VpiParent() ? o->VpiParent()->VpiName() : std::string_view()));
        s.Erase(o);
    }
}

} // namespace slang_uhdm

