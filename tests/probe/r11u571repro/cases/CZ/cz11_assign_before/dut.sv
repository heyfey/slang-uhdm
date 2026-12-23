// pass 571 CZ: an assignment precedes the casez.
module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    logic [3:0] r;
    r = 4'd9;
    casez (k)
      8'bzzzzzzz0: r = 4'd0;
      8'b00011111: r = 4'd5;
      default:     ;
    endcase
    return r;
  endfunction
  assign o = f(8'b00011111);
endmodule
