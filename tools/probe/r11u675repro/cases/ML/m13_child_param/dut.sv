module child #(parameter P = "x") (output logic [63:0] y);
  assign y = P;
endmodule
module dut(output logic [63:0] y);
  child #(.P("abc\
defg")) u (.y(y));
endmodule
