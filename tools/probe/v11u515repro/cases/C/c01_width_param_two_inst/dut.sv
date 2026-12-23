module child #(parameter W = 4)(output logic [7:0] y);
  function automatic logic [W-1:0] f(input int x);
    f = x + 1;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
module dut(output logic [7:0] y, output logic [7:0] z);
  child #(.W(4)) a(.y(y));
  child #(.W(12)) b(.y(z));
endmodule
