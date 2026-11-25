module child #(parameter string msg = "none") (input a, output y);
  assign y = a;
endmodule
module dut (input a, output y);
  child #(.msg("none")) u (.a(a), .y(y));
endmodule
