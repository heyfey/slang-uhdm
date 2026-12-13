module top (output logic [7:0] o);
  function automatic logic [7:0] f();
    automatic logic [1:0][3:0] s;
    s = 8'h0b;
    s[0] ^= 4'd3;
    return s;
  endfunction
  localparam logic [7:0] A = f();
  assign o = A;
endmodule
