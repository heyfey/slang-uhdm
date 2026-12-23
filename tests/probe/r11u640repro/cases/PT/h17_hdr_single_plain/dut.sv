interface itf #(parameter int A = 16) (); logic [A-1:0] a; endinterface
module leaf #(parameter int A = 5) (itf p); endmodule
module dut (); itf #(8) i0 (); leaf u (.p(i0)); endmodule
