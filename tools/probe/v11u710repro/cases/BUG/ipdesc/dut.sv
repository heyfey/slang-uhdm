module top (output logic [7:0] o);
  function automatic logic [7:0] f();
    automatic logic [7:0] s;
    s = '0;
    s[7 -: 4] = 4'd2;
    return s;
  endfunction
  localparam logic [7:0] A = f();
  assign o = A;
endmodule
