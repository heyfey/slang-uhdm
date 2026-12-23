module dut(output logic [3:0] o);
  localparam logic [7:0] P = 8'd3;
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      P:           f = 4'd1;
      8'bz0000000: f = 4'd0;
      8'b00011111: f = 4'd5;
      default:     f = 4'd9;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule
