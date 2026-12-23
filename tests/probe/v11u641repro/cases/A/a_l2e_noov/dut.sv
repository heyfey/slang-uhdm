typedef enum logic [1:0] { E0, E1 } e_t;
interface chan #(parameter type DT = logic [1:0]) ();
  DT data;
endinterface
module sink (chan ch, output logic o);
  assign o = ^ch.data;
endmodule
module dut (output logic o);
  chan c0 ();
  sink s (.ch(c0), .o(o));
endmodule
