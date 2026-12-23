program prg(output logic [7:0] bus);
  typedef enum logic [1:0] {PA, PB = 2'd2} p_t;
  assign bus[1:0] = PB;
endprogram
module top(output logic [7:0] bus);
  prg u(.bus(bus));
endmodule
