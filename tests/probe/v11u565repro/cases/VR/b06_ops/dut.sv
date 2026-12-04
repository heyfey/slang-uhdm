// a $unit:: variable in many operand positions
logic [7:0] uv;
module dut(input logic [7:0] a, input logic c, output logic [7:0] z, output logic y);
  always_comb begin
    z = c ? $unit::uv : ~$unit::uv;
    y = &$unit::uv;
    if ($unit::uv == a) z = {$unit::uv[3:0], a[3:0]};
    case (a)
      $unit::uv: y = 1'b0;
      default: ;
    endcase
  end
endmodule
