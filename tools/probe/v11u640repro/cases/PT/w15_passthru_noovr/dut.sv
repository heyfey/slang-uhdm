interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 6) (itf.m p); endmodule
module mid #(parameter int A = 5) (itf.m p); leaf l (.p(p)); endmodule
module dut (); itf #(8) arr[2] (); mid u (.p(arr[0])); endmodule
