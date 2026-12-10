module dut(output logic [7:0] o);
  typedef union packed {logic [3:0] a; logic [3:0] b;} u_t;
  function automatic logic [7:0] f();
    u_t l [2];
    l[0] = 8'h5;
    return l[0];
  endfunction
  assign o = f();
endmodule
