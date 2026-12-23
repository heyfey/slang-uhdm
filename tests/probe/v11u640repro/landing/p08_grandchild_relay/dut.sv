interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 5) (itf.m p); endmodule
module mid #(parameter int A = 6) (itf.m p); leaf u (.p(p)); endmodule
module dut (); itf #(8) x (); mid m0 (.p(x)); endmodule
