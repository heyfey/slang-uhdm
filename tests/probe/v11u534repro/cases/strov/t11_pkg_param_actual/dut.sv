package p;
  parameter string S = "from pkg";
endpackage
module child #(parameter string msg = "none") (input a, output y);
  assign y = a;
endmodule
module dut (input a, output y);
  child #(.msg(p::S)) u (.a(a), .y(y));
endmodule
