module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      8'b00000001: return 4'd1;
      8'b00011111: return 4'd5;
      8'bz0000000: return 4'd0;
      default:     return 4'd9;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule
