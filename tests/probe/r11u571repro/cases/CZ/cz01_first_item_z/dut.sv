// pass 571 CZ: a continuous assignment calls, with a constant actual, a
// function whose casez lists first an item whose digits begin with `z`.
module dut(output logic [3:0] o);
  function [3:0] f;
    input [7:0] k;
    casez (k)
      8'bzzzzzzz0: f = 4'd0;
      8'bzzzzzz01: f = 4'd1;
      8'b00011111: f = 4'd5;
      default:     f = 4'd9;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule
