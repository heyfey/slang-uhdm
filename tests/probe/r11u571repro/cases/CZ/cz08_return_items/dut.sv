// pass 571 CZ: the arms return; the first item begins with `z`.
module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      8'bzzzzzzz0: return 4'd0;
      8'b00011111: return 4'd5;
      default:     return 4'd9;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule
