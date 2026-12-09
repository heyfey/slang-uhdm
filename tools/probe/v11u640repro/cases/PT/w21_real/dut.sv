interface itf #(parameter real A = 1.5) (); logic a; modport m (input a); endinterface
module leaf #(parameter real A = 2.5 * 2) (itf.m p); endmodule
module dut (); itf #(3.5) arr[2] (); leaf u (.p(arr[0])); endmodule
