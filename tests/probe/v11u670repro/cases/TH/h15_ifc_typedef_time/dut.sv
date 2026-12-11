typedef time stamp_t;
interface ifc;
  stamp_t t;
endinterface
module top(output int a);
  ifc i();
  assign a = $bits(i.t);
endmodule
