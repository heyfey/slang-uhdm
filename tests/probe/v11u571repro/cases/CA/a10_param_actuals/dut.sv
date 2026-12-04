module dut #(parameter logic [3:0] A = 4'b0001) (output logic [3:0] o, output logic [3:0] p);
  localparam logic [3:0] B = 4'b1111;
  function automatic logic [3:0] f(input logic [7:0] k);
    casez (k)
      8'b00000001: f = 4'd1;
      8'bz0000000: f = 4'd0;
      8'b00011111: f = 4'd5;
      default:     f = 4'd9;
    endcase
  endfunction
  assign o = f({A, B});
  assign p = f(A + B);
endmodule
