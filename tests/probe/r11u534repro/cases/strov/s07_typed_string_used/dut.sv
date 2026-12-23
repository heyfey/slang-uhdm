module child #(parameter string msg = "none") (input a, output y);
  assign y = (msg == "abc") ? a : ~a;
endmodule
module dut(input a, output y);
  child #(.msg("abc")) u (.a(a), .y(y));
endmodule
