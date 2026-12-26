// unpacked arrays of an unpacked struct in a module: members of logic,
// of a nested unpacked struct, of bit and byte, of a packed array, of an
// enum; one and two dimensions; written whole, by element and by member
module top(input logic clk, input logic [3:0] d, output logic [3:0] q, output logic r);
  typedef struct { logic v; logic [3:0] data; } item_t;
  typedef struct { item_t a; logic [1:0] tag; } outer_t;
  typedef struct { bit b; byte y; } mixed_t;
  typedef enum logic { LO, HI } lv_t;
  typedef struct { lv_t lv; logic x; } with_enum_t;
  item_t items [0:3];
  outer_t outers [1:0];
  mixed_t mixes [0:1];
  with_enum_t wes [0:1];
  item_t grid [0:1][0:2];
  always_ff @(posedge clk) begin
    items[0].data <= d;
    items[1] <= items[0];
    outers[0].a <= items[1];
    outers[1].tag <= d[1:0];
    mixes[0].b <= d[0];
    wes[1].lv <= d[0] ? HI : LO;
    grid[1][2] <= items[1];
  end
  assign q = outers[0].a.data ^ grid[1][2].data;
  assign r = mixes[0].b ^ wes[1].x ^ (wes[1].lv == HI);
endmodule
