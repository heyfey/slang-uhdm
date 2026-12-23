module child #(parameter string msg = "none") (input a, output y);
  assign y = a;
endmodule
module dut (input a, output y);
  if (1) begin : g
    child #(.msg("in gen")) u (.a(a), .y(y));
  end
endmodule
