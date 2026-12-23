interface types_if;
  typedef logic [7:0] hdr_t;
endinterface
interface u_if(types_if types);
  typedef types.hdr_t hdr_t;
  function automatic logic [7:0] pack(logic [3:0] x);
    if (x[0]) begin
      hdr_t h;
      h = {x, ~x};
      return h;
    end
    else begin
      return 8'h0;
    end
  endfunction
endinterface
module top;
  types_if ti();
endmodule
