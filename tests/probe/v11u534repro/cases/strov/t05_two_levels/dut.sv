module leaf #(parameter string msg = "leafdef") (input a, output y);
  assign y = a;
endmodule
module mid #(parameter string msg = "middef") (input a, output y);
  leaf #(.msg(msg)) l (.a(a), .y(y));
endmodule
module dut (input a, output y);
  mid #(.msg("from top")) m (.a(a), .y(y));
endmodule
