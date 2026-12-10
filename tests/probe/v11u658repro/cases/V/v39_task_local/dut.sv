module dut;
  typedef union packed {logic [7:0] lo; logic [7:0] hi;} word_u;
  task automatic t();
    word_u loc [2];
    loc[1] = '1;
  endtask
endmodule
