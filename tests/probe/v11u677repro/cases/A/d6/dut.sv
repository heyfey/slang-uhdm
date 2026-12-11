module child(a, );
  input a;
endmodule
module dut(input i);
  child u(i);
endmodule
