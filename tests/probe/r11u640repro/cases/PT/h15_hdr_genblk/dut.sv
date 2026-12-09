interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 5) (itf.m p); endmodule
module dut (); itf #(8) arr[2] (); if (1) begin : g leaf u (.p(arr[0])); end endmodule
