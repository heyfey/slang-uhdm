interface types_if;
  logic z;
  modport mp(input z);
endinterface
interface a_if(types_if.mp types);
  logic b;
endinterface
module top;
  types_if ti();
endmodule
