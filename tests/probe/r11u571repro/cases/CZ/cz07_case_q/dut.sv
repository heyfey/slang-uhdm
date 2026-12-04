// pass 571 CZ: plain `case`, first item written with `?` digits.
module dut(output logic [3:0] o);
  function [3:0] f;
    input [3:0] k;
    case (k)
      4'b???0: f = 4'd2;
      4'b0011: f = 4'd3;
      default: f = 4'd9;
    endcase
  endfunction
  assign o = f(4'b0011);
endmodule
