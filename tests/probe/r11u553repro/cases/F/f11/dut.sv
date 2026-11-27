// negative lsb local, part-select by declared indices (PartSelectDeclRange shape)
module dut (output logic [9:0] g0);
  function automatic logic [9:0] cyc_init(int unsigned v);
    logic [9:-1] cnt;
    cnt = v;
    cnt = cnt - 'b1;
    return cnt[9:0];
  endfunction
  assign g0 = cyc_init(2);
endmodule
