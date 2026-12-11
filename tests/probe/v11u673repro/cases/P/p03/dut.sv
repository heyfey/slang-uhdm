module top(output int r [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    always_comb begin
      r[i] = 0;
      if (type(int) == type(logic [31:0])) r[i] = 1;
      case (type(logic [7:0]))
        type(bit [7:0]): r[i] = 2;
        type(4'd3), type(1): r[i] = 3;
        default: ;
      endcase
    end
  end
endmodule
