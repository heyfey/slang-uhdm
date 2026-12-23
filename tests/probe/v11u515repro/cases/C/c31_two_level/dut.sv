module leaf(output logic [7:0] y);
  function automatic logic [6:0] f(input int x);
    f = x + 2;
  endfunction
  localparam P = f(3);
  assign y = P;
endmodule
module mid(output logic [7:0] y);
  leaf l(.y(y));
endmodule
module dut(output logic [7:0] y);
  mid m(.y(y));
endmodule
