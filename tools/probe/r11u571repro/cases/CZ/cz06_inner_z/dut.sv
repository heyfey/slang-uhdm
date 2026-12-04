// pass 571 CZ: the first item's `z` digits are not leading (`1zzz`).
module dut(output logic [3:0] o);
  function [3:0] f;
    input [3:0] k;
    casez (k)
      4'b1zzz: f = 4'd7;
      4'b0001: f = 4'd1;
      default: f = 4'd9;
    endcase
  endfunction
  assign o = f(4'b0001);
endmodule
