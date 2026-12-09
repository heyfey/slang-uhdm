interface ifc; logic v; endinterface
(* keep *) module leaf (ifc p, input a); endmodule
module top (input x); ifc i (); leaf u (.p(i), .a(x)); endmodule
// residue of § ansiPortAttrLeak640
