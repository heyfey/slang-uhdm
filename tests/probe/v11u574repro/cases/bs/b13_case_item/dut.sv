module dut(input logic [15:0] v, input logic [3:0] s, output logic y);
  localparam int W [2] = '{4, 8};
  always_comb begin
    case (s)
      v[W[0]-1:0]: y = 1'b1;
      default: y = 1'b0;
    endcase
  end
endmodule
