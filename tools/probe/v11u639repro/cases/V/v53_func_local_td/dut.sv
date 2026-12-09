module dut (output logic [7:0] o);
  function automatic logic [7:0] mk();
    typedef struct packed { logic [3:0] a; logic [3:0] b; } fs_t;
    return fs_t'{a: 4'd2, default: '0};
  endfunction
  always_comb o = mk();
endmodule
