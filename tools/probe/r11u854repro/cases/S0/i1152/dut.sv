interface bus();
  logic a;
endinterface

module sub(bus iface [1:0]);
endmodule

module top();
  bus ifs [1:0] ();
  sub inst(ifs);
endmodule
