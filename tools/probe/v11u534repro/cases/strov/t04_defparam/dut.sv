module child #(parameter string msg = "none") (input a, output y);
  assign y = a;
endmodule
module dut (input a, output y);
  child u (.a(a), .y(y));
  defparam u.msg = "via defparam";
endmodule
