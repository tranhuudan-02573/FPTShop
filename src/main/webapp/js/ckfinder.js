function avatar(elementId, ava) {
    CKFinder.popup({
        chooseFiles: true,
        type: 'Avatar',
        width: 800,
        height: 600,
        onInit: function (finder) {
            finder.on('files:choose', function (evt) {
                var file = evt.data.files.first();
                var output = document.getElementById(elementId);
                var out = document.getElementById(ava);
                output.value = file.getUrl();
                out.src = file.getUrl();
            });

            finder.on('file:choose:resizedImage', function (evt) {
                var output = document.getElementById(elementId);
                output.value = evt.data.resizedUrl;
            });
        }
    });
}

function documents(file_name_id, file_url_id) { //'dynamic-table', 'file-field' ->table,file_field
    CKFinder.popup({
        chooseFiles: true,
        type: 'documents',
        width: 800,
        height: 600,
        onInit: function (finder) {
            finder.on('files:choose', function (evt) {

                var file = evt.data.files.first();
                console.log(file);
                // console.log(file);
                //Check chon 2 file giong nhau
                let arr = file_name_id.split('file-name');
                let index = 0;
                if (arr.length == 2) index = arr[1]; //current index

                if(document.getElementById('file-name'+index).value.trim() != "") return; //check thay doi file name

                if (findTheSameFileName(file.get('name'), index) > -1) { //check chon 2 file giong nhau
                    // return;


                    let file_field_index = document.getElementById('file-field' + index);
                    file_field_index.remove();
                    resetAllId(); //Reset id order
                }
                if (!doesFileExist(file.getUrl())) return; //Check duong dan khong ton tai

                var file_name = document.getElementById(file_name_id);
                file_name.value = file.get('name');
                var file_url = document.getElementById(file_url_id);
                file_url.value = file.getUrl();


                if (checkExistBlank()) return; //check da ton tai trường trống

                //clone
                // const node = document.getElementById(table).lastChild;
                const num_of_child = document.getElementById('dynamic-table').childElementCount;
                console.log("childdddddd: " + num_of_child);

                const node = document.getElementById('file-field0');
                const clone = node.cloneNode(true);

                clone.setAttribute('id', 'file-field' + (num_of_child));
                clone.querySelector('#file-name0').value = ""
                clone.querySelector('#file-name0').setAttribute('id', 'file-name' + (num_of_child))
                clone.querySelector('#file-url0').value = ""
                clone.querySelector('#file-url0').setAttribute('id', 'file-url' + (num_of_child))
                clone.querySelector('#field-title0').innerText = 'File '
                document.getElementById('dynamic-table').appendChild(clone);

            });
            finder.on('files:deleted', function (evt) {
                var files = evt.data.files;
                console.log(files[0].get('name'));
                let index = findTheSameFileName(files[0].get('name'), -1)
                if (index > -1) {
                    let file_field_index = document.getElementById('file-field' + index);
                    file_field_index.remove();
                    resetAllId(); //Reset id order
                    console.log("AAAAA");
                }
                // var title_field = document.getElementById(title);
                // title_field.parentElement.remove()
                // out.value = "";
            });
            // finder.on('files:selected', function (evt) {
            //     var file = evt.data.files.first();
            //     var output = document.getElementById(elementId);
            //     output.value = file.getUrl();
            //     var out = document.getElementById(input);
            //     out.value = file.get( 'name' );
            // });
            // finder.on('files:selected', function (evt) {
            //     var file = evt.data.files.first();
            //     console.log(file.get('name'));
            // });


            // finder.on('file:rename', function (data) {
            //     // Your event handler
            //     var file = data.file;
            //     console.log("Tien nek");
            // });
            finder.on('dialog:RenameFile:ok', function (evt) {
                // Your event handler
                console.log('Dang vo')
                setTimeout(() => {
                    var file = evt.data.context.file;

                    console.log(evt.data);
                    console.log(file.get('name'));
                    console.log(file._previousAttributes.name);
                    let index = findTheSameFileName(file._previousAttributes.name, -1);
                    console.log("indexxxx" + index);
                    if (index > -1) {

                        let element = document.getElementById('file-field' + index);
                        console.log(element.querySelector("#file-url" + index));

                        // console.log(element.querySelector('#file-name'+index));

                        element.querySelector('#file-name' + index).value = file.get('name')
                        let old_url = element.querySelector('#file-url' + index).value;

                        old_url = old_url.substring(0, old_url.lastIndexOf("/"));
                        console.log(old_url)

                        element.querySelector('#file-url' + index).value = old_url + "/" + file.get('name');
                    }
                    console.log('da ra');
                }, 100);
            });


        }
    });

}



function resetAllId() {
    let element = document.getElementById('dynamic-table');
    let children = element.children;
    // console.log(children)
    for (let i = 0; i < children.length; i++) {
        let child = children[i];

        let child_id = child.getAttribute('id');
        let arr = child_id.split('file-field');
        let index = 0;
        if (arr.length == 2) index = arr[1]; //current index

        child.querySelector(('#file-name' + index)).setAttribute('id', 'file-name' + i)
        child.querySelector('#file-url' + index).setAttribute('id', 'file-url' + i)
        child.setAttribute('id', 'file-field' + i);

    }
}


function findTheSameFileName(fileName, index) {
    fileName = fileName.trim();
    let i = 0;
    let file_name_field;
    while (true) {
        if (index == i) {
            i++;
            continue;
        }
        file_name_field = document.getElementById('file-name' + i);
        if (file_name_field != null) {
            if (file_name_field.value.trim() == fileName) return i;
        } else return -1;

        i++;
    }
}

function checkExistBlank() {
    let i = 0;
    let file_name_field;
    while (true) {

        file_name_field = document.getElementById('file-name' + i);
        if (file_name_field != null) {
            if (file_name_field.value.trim() == "") return true;
        } else return false;

        i++;
    }
}

function doesFileExist(urlToFile) {
    var xhr = new XMLHttpRequest();
    xhr.open('HEAD', urlToFile, false);
    xhr.send();

    if (xhr.status == "404") {
        return false;
    } else {
        return true;
    }
}

function upload(type, url = null, img = null) {
    CKFinder.popup({
        chooseFiles: true,
        type: type,
        width: 800,
        height: 600,
        onInit: function (finder) {
            finder.on('files:choose', function (evt) {
                var file = evt.data.files.first();
                if (url != null) {
                    var out = document.getElementById(url);
                    out.src = file.getUrl();
                }
                if (img != null) {
                    var output = document.getElementById(img);
                    output.value = file.getUrl();
                }
            });

            finder.on('file:choose:resizedImage', function (evt) {
                var output = document.getElementById(img);
                output.value = evt.data.resizedUrl;
            });
        }
    });
}

function open_ckfinder(elementId, type, img = null) {
    var config = {
        chooseFiles: true,
        type: type,
        width: 800,
        height: 600,
        onInit: function (finder) {
            finder.on('files:choose', function (evt) {
                var file = evt.data.files.first();
                var output = document.getElementById(elementId);
                output.value = file.getUrl();
                if (img != null) {
                    var imgpath = document.getElementById(img);
                    imgpath.src = file.getUrl();
                }
            });

            finder.on('file:choose:resizedImage', function (evt) {
                var output = document.getElementById(elementId);
                output.value = evt.data.resizedUrl;
                if (img != null) {
                    var imgpath = document.getElementById(img);
                    imgpath.src = file.getUrl();
                }
            });
        }
    };
    CKFinder.popup(config);
}





