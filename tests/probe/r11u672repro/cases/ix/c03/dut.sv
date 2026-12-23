module dut(input logic [3:0] arr [4], input logic s, output logic [3:0] x);
  always_comb begin
    case (s)
      1'b0: x = arr.xor() with (item.index[0] ? item : 4'h0);
      default: x = arr.xor() with (item.index[1] ? item : 4'h0);
    endcase
  end
endmodule
