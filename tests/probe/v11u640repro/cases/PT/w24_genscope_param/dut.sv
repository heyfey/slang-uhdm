interface itf #(parameter int A = 16) (); logic [A-1:0] a; modport m (input a); endinterface
module leaf #(parameter int A = 2 + 3) (itf.m p); endmodule
module dut (); itf #(8) arr[2] (); if (1) begin : g localparam int A = 7; leaf u (.p(arr[0])); end endmodule
