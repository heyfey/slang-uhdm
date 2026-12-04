module dut(output logic [3:0] o);
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k[7:4])
      4'b0011: f = 4'd1;
      4'bz000: f = 4'd0;
      4'b0001: f = 4'd5;
      default: f = 4'd9;
    endcase
  endfunction
  assign o = f(8'b00011111);
endmodule
