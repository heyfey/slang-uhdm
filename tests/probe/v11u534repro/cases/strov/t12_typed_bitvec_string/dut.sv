module child #(parameter logic [8*4-1:0] msg = "none") (input a, output y);
  assign y = a;
endmodule
module dut (input a, output y);
  child #(.msg("abcd")) u (.a(a), .y(y));
endmodule
