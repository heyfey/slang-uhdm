module child #(parameter A = 1)(output logic [7:0] y);
  function automatic logic [7:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(A);
  assign y = P;
endmodule
module dut(output logic [7:0] y, output logic [7:0] z, output logic [7:0] w);
  child #(.A(1)) a(.y(y));
  child #(.A(1)) b(.y(z));
  child #(.A(6)) c(.y(w));
endmodule
