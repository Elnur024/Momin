import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChooseCityPage extends StatefulWidget {
  const ChooseCityPage({Key? key}) : super(key: key);

  @override
  State<ChooseCityPage> createState() => _ChooseCityPageState();
}

class _ChooseCityPageState extends State<ChooseCityPage> {
  List<String> cities =  ["Ağcabədi", "Ağdam", "Ağdaş", "Ağstafa", "Ağsu", "Astara", "Babək", "Bakı", "Balakən", "Beyləqan", "Bərdə", "Biləsuvar", "Cəbrayıl", "Cəlilabad", "Culfa", "Daşkəsən", "Füzuli", "Gədəbəy", "Gəncə", "Goranboy", "Göyçay", "Göygöl", "Hacıqabul", "İmişli", "İsmayıllı", "Kəlbəcər", "Kəngərli", "Kürdəmir", "Laçın", "Lerik", "Lənkəran", "Masallı", "Mingəçevir", "Naftalan", "Naxçıvan", "Neftçala", "Oğuz", "Ordubad", "Qax", "Qazax", "Qəbələ", "Qobustan", "Quba", "Qubadlı", "Qusar", "Saatlı", "Sabirabad", "Salyan", "Samux", "Sədərək", "Siyəzən", "Sumqayıt", "Şabran", "Şahbuz", "Şamaxı", "Şəki", "Şəmkir", "Şərur", "Şirvan", "Şuşa", "Tərtər", "Tovuz", "Ucar", "Xaçmaz", "Xankəndi", "Xızı", "Xocalı", "Xocavənd", "Yardımlı", "Yevlax", "Zaqatala", "Zəngilan", "Zərdab"];
  List<double> latitudes = [40.0487, 39.9902, 40.6481, 40.2825, 41.1203, 40.5707, 38.4550, 39.1543, 40.4093, 41.7251, 39.7593, 40.3744, 39.4583, 39.3987, 39.2090, 38.9557, 40.5203, 40.5853, 39.9123, 39.6007, 40.5653, 40.6828, 40.6070, 40.6503, 40.5804, 40.0392, 39.4554, 41.4701, 39.6289, 39.8175, 39.6214, 40.4444, 40.9047, 41.6313, 39.8706, 40.7897, 40.0986, 40.2589, 41.4202, 41.0921, 40.9819, 40.5315, 40.9391, 41.3595, 41.4263, 39.6319, 38.7741, 38.7524, 38.8965, 39.0342, 40.7700, 40.5076, 39.2094, 39.0738, 41.0733, 39.0489, 39.9335, 39.9844, 39.9328, 40.7601, 41.0906, 40.5995, 40.4233, 39.4055, 40.9222, 40.8139, 40.5674, 40.2263, 40.5032, 39.8311, 40.5746, 39.7600, 40.4567, 40.5548, 40.6301, 39.2968, 40.9983, 41.6301, 39.3185, 40.5000];
  List<double> longitudes = [47.4615, 46.9282, 47.4735, 46.1216, 45.4566, 48.4007, 48.5236, 45.4386, 49.8671, 46.4089, 47.1296, 47.1264, 48.5611, 46.9782, 48.5263, 45.6300, 46.0754, 46.4616, 46.7903, 47.3556, 45.8132, 46.3171, 46.7879, 47.7429, 46.3243, 48.9361, 48.5846, 48.8124, 46.7486, 46.8294, 47.0117, 49.7595, 48.9172, 48.6828, 48.0681, 48.0692, 46.3269, 48.1564, 46.9206, 45.3600, 47.8455, 49.0610, 46.9794, 48.5095, 48.7665, 46.5485, 47.9221, 48.8189, 48.4912, 48.6653, 47.0482, 46.8156, 45.3260, 48.7080, 48.3916, 46.0379, 47.5208, 48.4773, 47.7388, 47.4115, 48.5236, 49.1234, 48.9347, 47.7843, 47.3305, 47.5957, 48.9234, 47.0023, 48.6347, 46.7542, 46.6425, 46.1105, 47.8564, 46.8791, 48.5236, 48.3475, 46.7234, 46.6711, 47.1235, 47.6000];
  List<int> cityDiffMins = [11, 12, 9, 18, 6, 6, 19, 0, 13, 10, 11, 6, 11, 5, 18, 16, 11, 17, 14, 13, 8, 14, 4, 8, 7, 16, 20, 7, 14, 7, 5, 5, 11, 13, 19, 3, 9, 17, 11, 18, 9, 4, 6, 14, 6, 7, 6, 5, 14, 22, 3, 1, 4, 19, 5, 10, 16, 21, 4, 13, 12, 17, 9, 5, 13, 3, 13, 12, 8, 11, 12, 13, 9];
  var searchController = TextEditingController();

  bool searched = false;

  List<String> searchedCities = ['a','b'];
  @override
  Widget build(BuildContext context) {
    print(cities.length);
    print(latitudes.length);
    print(longitudes.length);
    return Scaffold(
      appBar: AppBar(
        title: Text('Şəhər seçin'),
      ),
      body: Column(
        children: [
          /*Padding(
              padding: const EdgeInsets.all(12.0),
              child: TextField(
                  textInputAction: TextInputAction.search,
                  onChanged: (txt) {
                    searchedCities.clear();
                    cities.forEach((city) {
                      if(city.isNotEmpty){
                        if(city.toLowerCase()
                            .replaceAll('ç', 'c')
                            .replaceAll('ı', 'i')
                            .replaceAll('ğ', 'g')
                            .replaceAll('ö', 'o')
                            .replaceAll('ü', 'u')
                            .replaceAll('ə', 'e')
                            .replaceAll('ş', 's')
                            .replaceAll('w', 's')
                            .contains(searchController.text.toLowerCase()
                            .replaceAll('ç', 'c')
                            .replaceAll('ı', 'i')
                            .replaceAll('ğ', 'g')
                            .replaceAll('ö', 'o')
                            .replaceAll('ü', 'u')
                            .replaceAll('ə', 'e')
                            .replaceAll('ş', 's')
                            .replaceAll('w', 's'))){
                          searchedCities.add(city);
                        }
                      }
                    });
                    setState(() {
                      searched = true;
                    });
                  },
                  onEditingComplete: () {
                    searchedCities.clear();
                    cities.forEach((city) {
                      if(city.isNotEmpty){
                        if(city.toLowerCase()
                            .replaceAll('ç', 'c')
                            .replaceAll('ı', 'i')
                            .replaceAll('ğ', 'g')
                            .replaceAll('ö', 'o')
                            .replaceAll('ü', 'u')
                            .replaceAll('ə', 'e')
                            .replaceAll('ş', 's')
                            .replaceAll('w', 'u')
                            .contains(searchController.text.toLowerCase()
                            .replaceAll('ç', 'c')
                            .replaceAll('ı', 'i')
                            .replaceAll('ğ', 'g')
                            .replaceAll('ö', 'o')
                            .replaceAll('ü', 'u')
                            .replaceAll('ə', 'e')
                            .replaceAll('ş', 's')
                            .replaceAll('w', 'u'))){
                          searchedCities.add(city);
                        }
                      }
                    });
                    setState(() {
                      searched = true;
                    });
                  },
                  controller: searchController,
                  decoration: InputDecoration(
                      fillColor: Colors.white,
                      filled: true,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30.0),
                          borderSide: const BorderSide(width: 0.8)),
                      enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20.0),
                          borderSide: BorderSide(
                              width: 0.8,
                              color: Theme.of(context).primaryColor)),
                      hintText: "Şəhər axtar",
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          searchedCities.clear();
                          cities.forEach((city) {
                            if(city.isNotEmpty){
                              if(city.toLowerCase()
                                  .replaceAll('ç', 'c')
                                  .replaceAll('ı', 'i')
                                  .replaceAll('ğ', 'g')
                                  .replaceAll('ö', 'o')
                                  .replaceAll('ü', 'u')
                                  .replaceAll('ə', 'e')
                                  .replaceAll('ş', 's')
                                  .replaceAll('w', 'u')
                                  .contains(searchController.text.toLowerCase()
                                  .replaceAll('ç', 'c')
                                  .replaceAll('ı', 'i')
                                  .replaceAll('ğ', 'g')
                                  .replaceAll('ö', 'o')
                                  .replaceAll('ü', 'u')
                                  .replaceAll('ə', 'e')
                                  .replaceAll('ş', 's')
                                  .replaceAll('w', 'u'))){
                                searchedCities.add(city);
                              }
                            }
                          });
                          setState(() {
                            searched = true;
                          });
                        },
                      )))),*/
          Expanded(
            child: ListView.builder(
                itemCount: searched?searchedCities.length : cities.length,
                itemBuilder: (context, index){
                  return ListTile(
                    leading: Text(searched?searchedCities[index]:cities[index]),
                    onTap: () {
                      _saveCity(searched ? searchedCities[index] : cities[index], latitudes[index], longitudes[index], cityDiffMins[index]);
                      Navigator.pop(context);
                      // _sendDataBack(context,searched? searchedCities[index] : cities[index]);
                    },
                  );
                }
            ),
          ),
        ],
      ),
    );
  }
  Future<void> _saveCity(String cityName, double latitude, double longitude, int cityDiffMins) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Save the city data
    prefs.setString('cityName', cityName);
    prefs.setDouble('latitude', latitude);
    prefs.setDouble('longitude', longitude);
    prefs.setInt('cityDiffMins', cityDiffMins);

    print("City saved: $cityName, Latitude: $latitude, Longitude: $longitude, CityDiffMins");
  }

  void _sendDataBack(BuildContext context, String txt) {
    String textToSendBack = txt;
    Navigator.pop(context, textToSendBack);
  }

}
