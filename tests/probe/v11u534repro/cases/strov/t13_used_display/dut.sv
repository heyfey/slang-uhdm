module child #(parameter string msg = "none") (input a, output y);
  assign y = a;
  initial $display("%s", msg);
endmodule
module dut (input a, output y);
  child #(.msg("say hi")) u (.a(a), .y(y));
endmodule
