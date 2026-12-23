module top;
  logic [3:0] a;
  initial begin
    case (type(a))
      type(logic [3:0]): ;
    endcase
  end
endmodule
