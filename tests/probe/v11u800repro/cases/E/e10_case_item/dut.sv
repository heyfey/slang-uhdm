module dut(input logic [1:0] a);
  initial begin
    case (a)
      0: fork join_any
      1: fork : one join_none : one
      default: fork : d join : d
    endcase
  end
endmodule
