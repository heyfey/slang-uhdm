package pk;
  typedef logic [11:0] r_t;
endpackage
interface bus_if;
  function automatic pk::r_t get();
    get = 12'd1;
    get = get + 12'd2;
  endfunction
endinterface
module top (output pk::r_t o);
  bus_if u();
  assign o = u.get();
endmodule
