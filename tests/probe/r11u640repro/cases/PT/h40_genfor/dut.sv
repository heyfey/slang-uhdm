interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 5) (itf.m p); endmodule
module dut (); itf #(8) arr[2] (); for (genvar k = 0; k < 2; k++) begin : g leaf u (.p(arr[k])); end endmodule
