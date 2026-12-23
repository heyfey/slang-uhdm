package pk; parameter int X = 5; endpackage
interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = pk::X) (itf.m p); endmodule
module dut (); itf #(8) arr[2] (); leaf u (.p(arr[0])); endmodule
// residue of § pvRecvParamTs640
