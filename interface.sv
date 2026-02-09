interface int_face #(parameter int WIDTH = 32);

    logic  valid;
    logic  ready;
    logic [WIDTH-1:0] data;

    modport inwards (
        input  valid,
        output ready,
        input  data
    );


    modport outwards (
        output valid,
        input  ready,
        output data
    );


endinterface:int_face