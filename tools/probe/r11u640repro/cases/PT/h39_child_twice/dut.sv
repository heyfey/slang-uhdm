interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 5) (itf.m p); endmodule
module mid (itf.m q); leaf u (.p(q)); endmodule
module dut (); itf #(8) i0 (); itf #(9) i1 (); mid m0 (i0); mid m1 (i1); endmodule
// residue of § pvRecvParamTs640
